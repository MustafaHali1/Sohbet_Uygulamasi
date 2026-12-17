// ============================================================================
// _shared/fcm_v1.ts
// Google OAuth2 (RS256) Token Üretici + Evrensel FCM HTTP v1 Gönderici
// Kural 7: FCM_PRIVATE_KEY yalnızca Supabase Secrets ortamında bulunur.
// ============================================================================

import { SupabaseClient } from "https://esm.sh/@supabase/supabase-js@2";

interface CachedAccessToken {
  token: string;
  expiresAtMs: number;
}

let cachedToken: CachedAccessToken | null = null;

function base64UrlEncode(input: Uint8Array | string): string {
  const bytes =
    typeof input === "string" ? new TextEncoder().encode(input) : input;
  let binary = "";
  for (const b of bytes) binary += String.fromCharCode(b);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

async function importPrivateKey(pem: string): Promise<CryptoKey> {
  const cleanPem = pem
    .replace(/\\n/g, "\n")
    .replace("-----BEGIN PRIVATE KEY-----", "")
    .replace("-----END PRIVATE KEY-----", "")
    .replace(/\s+/g, "");
  const der = Uint8Array.from(atob(cleanPem), (c) => c.charCodeAt(0));
  return await crypto.subtle.importKey(
    "pkcs8",
    der.buffer,
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"],
  );
}

/** Google OAuth2 erişim jetonunu üretir ve bellekte 55 dakika önbellekler. */
export async function getFcmAccessToken(): Promise<string> {
  if (cachedToken && Date.now() < cachedToken.expiresAtMs) {
    return cachedToken.token;
  }

  const clientEmail = Deno.env.get("FCM_CLIENT_EMAIL") ?? "";
  const privateKeyPem = Deno.env.get("FCM_PRIVATE_KEY") ?? "";
  if (!clientEmail || !privateKeyPem) {
    throw new Error("FCM_CLIENT_EMAIL veya FCM_PRIVATE_KEY tanımlı değil.");
  }

  const nowSec = Math.floor(Date.now() / 1000);
  const header = base64UrlEncode(JSON.stringify({ alg: "RS256", typ: "JWT" }));
  const claim = base64UrlEncode(
    JSON.stringify({
      iss: clientEmail,
      scope: "https://www.googleapis.com/auth/firebase.messaging",
      aud: "https://oauth2.googleapis.com/token",
      iat: nowSec,
      exp: nowSec + 3600,
    }),
  );

  const signingInput = `${header}.${claim}`;
  const key = await importPrivateKey(privateKeyPem);
  const sigBuffer = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    key,
    new TextEncoder().encode(signingInput),
  );
  const jwt = `${signingInput}.${base64UrlEncode(new Uint8Array(sigBuffer))}`;

  const tokenRes = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion: jwt,
    }),
  });

  if (!tokenRes.ok) {
    throw new Error(`OAuth2 token hatası: ${tokenRes.status}`);
  }

  const body = await tokenRes.json();
  cachedToken = {
    token: body.access_token,
    expiresAtMs: Date.now() + 55 * 60 * 1000,
  };
  return cachedToken.token;
}

export interface FcmGonderimIstegi {
  fcmToken: string;
  title: string;
  body: string;
  channelId: string;
  roomId: string;
  messageId?: string;
  route?: string;
  eventType: string;
  badgeCount?: number;
  timestampMs?: number;
  soundEnabled?: boolean;
}

/** Tek cihaza FCM HTTP v1 bildirimi yollar; geçersiz token'ı otomatik temizler. */
export async function gonderFcmBildirimi(
  supabaseAdmin: SupabaseClient,
  istek: FcmGonderimIstegi,
): Promise<"sent" | "pruned" | "failed"> {
  const projectId = Deno.env.get("FCM_PROJECT_ID") ?? "";
  const accessToken = await getFcmAccessToken();

  const tagKey = istek.route === "/requests" ? "requests_inbox" : `room_${istek.roomId}`;

  const response = await fetch(
    `https://fcm.googleapis.com/v1/projects/${projectId}/messages:send`,
    {
      method: "POST",
      headers: {
        Authorization: `Bearer ${accessToken}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        message: {
          token: istek.fcmToken,
          notification: { title: istek.title, body: istek.body },
          data: {
            type: istek.eventType,
            room_id: istek.roomId,
            message_id: istek.messageId ?? "",
            route: istek.route ?? "",
            channel_id: istek.channelId,
            timestamp_ms: String(istek.timestampMs ?? Date.now()),
            badge_count: String(istek.badgeCount ?? 1),
          },
          android: {
            priority: "high",
            notification: {
              channel_id: istek.channelId,
              tag: tagKey,
              click_action: "FLUTTER_NOTIFICATION_CLICK",
              notification_count: istek.badgeCount ?? 1,
              default_sound: istek.soundEnabled !== false,
              default_vibrate_timings: istek.soundEnabled !== false,
            },
          },
          apns: {
            payload: {
              aps: {
                sound: istek.soundEnabled !== false ? "default" : undefined,
                badge: istek.badgeCount ?? 1,
                "thread-id": tagKey,
              },
            },
          },
        },
      }),
    },
  );

  if (response.ok) return "sent";

  const errorText = await response.text();
  if (
    response.status === 404 ||
    errorText.includes("UNREGISTERED") ||
    errorText.includes("INVALID_ARGUMENT")
  ) {
    await supabaseAdmin
      .from("user_devices")
      .delete()
      .eq("fcm_token", istek.fcmToken);
    return "pruned";
  }
  return "failed";
}
