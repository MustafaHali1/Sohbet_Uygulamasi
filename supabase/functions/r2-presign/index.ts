// ============================================================================
// r2-presign/index.ts
// Cloudflare R2 (500 MB+ Tek Dosya, Sıfır Egress) için AWS SigV4 Presigned URL
// Üreticisi — JWT + Oda Üyeliği (Zero-Trust) Korumalı
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const enc = new TextEncoder();

function toHex(buf: ArrayBuffer): string {
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

async function sha256Hex(data: string): Promise<string> {
  return toHex(await crypto.subtle.digest("SHA-256", enc.encode(data)));
}

async function hmacSha256(key: ArrayBuffer | Uint8Array, msg: string): Promise<ArrayBuffer> {
  const cryptoKey = await crypto.subtle.importKey(
    "raw",
    key,
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["sign"],
  );
  return crypto.subtle.sign("HMAC", cryptoKey, enc.encode(msg));
}

function uriEncodePath(path: string): string {
  return path
    .split("/")
    .map((seg) => encodeURIComponent(seg).replace(/[!'()*]/g, (c) => "%" + c.charCodeAt(0).toString(16).toUpperCase()))
    .join("/");
}

async function buildPresignedUrl(params: {
  method: "PUT" | "GET";
  host: string;
  region: string;
  accessKeyId: string;
  secretAccessKey: string;
  bucket: string;
  objectKey: string;
  expiresSec: number;
}): Promise<string> {
  const now = new Date();
  const amzDate = now.toISOString().replace(/[:-]|\.\d{3}/g, "");
  const dateStamp = amzDate.slice(0, 8);
  const host = params.host;
  const canonicalUri = `/${params.bucket}/${uriEncodePath(params.objectKey)}`;
  const credentialScope = `${dateStamp}/${params.region}/s3/aws4_request`;

  const queryParams = new URLSearchParams({
    "X-Amz-Algorithm": "AWS4-HMAC-SHA256",
    "X-Amz-Credential": `${params.accessKeyId}/${credentialScope}`,
    "X-Amz-Date": amzDate,
    "X-Amz-Expires": String(params.expiresSec),
    "X-Amz-SignedHeaders": "host",
  });
  queryParams.sort();
  const canonicalQuery = queryParams.toString().replace(/\+/g, "%20");
  const canonicalHeaders = `host:${host}\n`;
  const canonicalRequest = [
    params.method,
    canonicalUri,
    canonicalQuery,
    canonicalHeaders,
    "host",
    "UNSIGNED-PAYLOAD",
  ].join("\n");

  const stringToSign = [
    "AWS4-HMAC-SHA256",
    amzDate,
    credentialScope,
    await sha256Hex(canonicalRequest),
  ].join("\n");

  const kDate = await hmacSha256(enc.encode(`AWS4${params.secretAccessKey}`), dateStamp);
  const kRegion = await hmacSha256(kDate, params.region);
  const kService = await hmacSha256(kRegion, "s3");
  const kSigning = await hmacSha256(kService, "aws4_request");
  const signature = toHex(await hmacSha256(kSigning, stringToSign));

  return `https://${host}${canonicalUri}?${canonicalQuery}&X-Amz-Signature=${signature}`;
}

Deno.serve(async (req) => {
  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return Response.json({ error: "Oturum gerekli." }, { status: 401 });
    }

    const endpointEnv = (Deno.env.get("R2_ENDPOINT") ?? "")
      .replace(/^https?:\/\//, "")
      .replace(/\/$/, "");
    const accountId = Deno.env.get("R2_ACCOUNT_ID") ?? "";
    const host = endpointEnv || (accountId ? `${accountId}.r2.cloudflarestorage.com` : "");
    const region = Deno.env.get("R2_REGION") ?? (endpointEnv ? "eu-central-003" : "auto");
    const accessKeyId = Deno.env.get("R2_ACCESS_KEY_ID") ?? "";
    const secretAccessKey = Deno.env.get("R2_SECRET_ACCESS_KEY") ?? "";
    const bucket = Deno.env.get("R2_BUCKET_NAME") ?? "sohbet-media";

    if (!host || !accessKeyId || !secretAccessKey) {
      return Response.json(
        { configured: false, error: "S3/R2 depolama anahtarları henüz tanımlanmamış." },
        { status: 503 },
      );
    }

    const supabaseUser = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_ANON_KEY") ?? "",
      { global: { headers: { Authorization: authHeader } } },
    );

    const { data: userData, error: userErr } = await supabaseUser.auth.getUser();
    if (userErr || !userData.user) {
      return Response.json({ error: "Geçersiz oturum." }, { status: 401 });
    }

    const body = await req.json();
    const action = body.action === "download" ? "GET" : "PUT";
    const roomId = String(body.room_id ?? "").trim();
    const objectKey = String(body.object_key ?? "").trim();
    const fileSize = Number(body.file_size_bytes ?? 0);

    if (!roomId || !objectKey || !objectKey.startsWith(`${roomId}/`)) {
      return Response.json({ error: "Geçersiz dosya yolu." }, { status: 400 });
    }
    if (action === "PUT" && fileSize > 524288000) {
      return Response.json({ error: "Tek dosya sınırı 500 MB." }, { status: 413 });
    }

    // Zero-Trust: Yalnızca odanın aktif üyesi yükleyebilir veya indirebilir
    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );
    const { data: member } = await supabaseAdmin
      .from("room_members")
      .select("user_id")
      .eq("room_id", roomId)
      .eq("user_id", userData.user.id)
      .maybeSingle();

    if (!member) {
      return Response.json({ error: "Bu odaya erişim yetkiniz yok." }, { status: 403 });
    }

    const url = await buildPresignedUrl({
      method: action,
      host,
      region,
      accessKeyId,
      secretAccessKey,
      bucket,
      objectKey,
      expiresSec: action === "PUT" ? 900 : 3600,
    });

    return Response.json({ configured: true, url, bucket, object_key: objectKey });
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});
