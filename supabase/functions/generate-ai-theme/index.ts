// ============================================================================
// generate-ai-theme/index.ts
// AI Tema Stüdyosu — Gemini 2.5 Flash + Serper Google Images + Wikimedia + AI
// Kural 7: GEMINI_API_KEY ve SERPER_API_KEY yalnızca Supabase Secrets'ta saklanır.
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const GUNLUK_KOTA = 5;

async function serperGorselAra(sorgu: string): Promise<string | null> {
  const serperKey = Deno.env.get("SERPER_API_KEY") ?? "";
  const temiz = sorgu.trim();
  if (!serperKey || temiz.length < 2) return null;
  try {
    const yanit = await fetch("https://google.serper.dev/images", {
      method: "POST",
      headers: {
        "X-API-KEY": serperKey,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({ q: temiz, num: 8 }),
    });
    if (!yanit.ok) return null;
    const veri = await yanit.json();
    const gorseller = (veri?.images ?? []) as Array<Record<string, unknown>>;
    for (const g of gorseller) {
      const url = String(g.imageUrl ?? "");
      const width = Number(g.imageWidth ?? 0);
      if (url.startsWith("https://") && width >= 400) {
        return url;
      }
    }
    // Genişlik bilgisi gelmeyen sonuçlar için ikinci geçiş
    for (const g of gorseller) {
      const url = String(g.imageUrl ?? "");
      if (url.startsWith("https://")) return url;
    }
  } catch {
    // Hata durumunda Wikimedia yedeğine düşer.
  }
  return null;
}

async function wikimediaGorselAra(sorgu: string): Promise<string | null> {
  const temiz = sorgu.trim();
  if (temiz.length < 2) return null;
  try {
    const url =
      `https://commons.wikimedia.org/w/api.php?action=query&generator=search` +
      `&gsrnamespace=6&gsrsearch=${encodeURIComponent(temiz)}&gsrlimit=8` +
      `&prop=imageinfo&iiprop=url|mime|dimensions&iiurlwidth=1080&format=json`;
    const yanit = await fetch(url, {
      headers: { "User-Agent": "SohbetUygulamasi/1.0 (https://github.com/MustafaHali1)" },
    });
    if (!yanit.ok) return null;
    const veri = await yanit.json();
    const sayfalar = Object.values(veri?.query?.pages ?? {}) as Array<Record<string, unknown>>;
    for (const sayfa of sayfalar) {
      const infoList = sayfa.imageinfo as Array<Record<string, unknown>> | undefined;
      const info = infoList?.[0];
      if (!info) continue;
      const mime = String(info.mime ?? "");
      const width = Number(info.width ?? 0);
      if ((mime === "image/jpeg" || mime === "image/png" || mime === "image/webp") && width >= 480) {
        const thumb = String(info.thumburl ?? "");
        const orig = String(info.url ?? "");
        if (thumb.startsWith("https://")) return thumb;
        if (orig.startsWith("https://")) return orig;
      }
    }
  } catch {
    // Web arama başarısız olursa sessizce null döner.
  }
  return null;
}

Deno.serve(async (req) => {
  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return Response.json({ error: "Yetkisiz istek." }, { status: 401 });
    }

    const supabaseUser = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_ANON_KEY") ?? "",
      { global: { headers: { Authorization: authHeader } } },
    );

    const { data: { user }, error: authErr } = await supabaseUser.auth.getUser();
    if (authErr || !user) {
      return Response.json({ error: "Geçersiz oturum." }, { status: 401 });
    }

    const body = await req.json();
    const rawPrompt = String(body.prompt ?? "").replace(/[\r\n\t<>]/g, " ").trim();
    const sourceMode = ["auto", "web", "ai"].includes(String(body.source_mode))
      ? String(body.source_mode)
      : "auto";
    if (rawPrompt.length < 2 || rawPrompt.length > 120) {
      return Response.json({ error: "Tema açıklaması 2 ile 120 karakter arasında olmalıdır." }, { status: 400 });
    }

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );

    const now = new Date();
    const today = now.toISOString().slice(0, 10);
    const nextResetAt = new Date(
      Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate() + 1, 0, 0, 0),
    ).toISOString();
    const { data: prefs } = await supabaseAdmin
      .from("user_preferences")
      .select("ai_theme_daily_count, ai_theme_reset_date")
      .eq("user_id", user.id)
      .single();

    const currentCount = prefs?.ai_theme_reset_date === today ? (prefs.ai_theme_daily_count ?? 0) : 0;
    if (currentCount >= GUNLUK_KOTA) {
      return Response.json(
        {
          error: "limit_reached",
          remaining_quota: 0,
          next_reset_at: nextResetAt,
        },
        { status: 429 },
      );
    }

    const geminiKey = Deno.env.get("GEMINI_API_KEY") ?? "";
    if (!geminiKey) {
      return Response.json({ error: "Sunucu AI anahtarı yapılandırılmamış." }, { status: 500 });
    }

    const geminiRes = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${geminiKey}`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          systemInstruction: {
            parts: [{
              text: "Sen bir mobil sohbet uygulaması tema ve duvar kağıdı tasarımcısısın. " +
                "Kullanıcının isteğine göre WCAG AA (>=4.5:1) kontrastlı 10 HEX renk tokenı, desen tipi ve arka plan görsel stratejisi üret.\n" +
                "KURALLAR:\n" +
                "- Kullanıcı 'kareli' / 'damalı' / 'checkerboard' (ör. kareli Barca) isterse pattern='checkerboard', wallpaper_mode='none', search_query='', wallpaper_prompt=''.\n" +
                "- Kullanıcı 'çapraz' / 'diyagonal' isterse pattern='diagonalStripes', wallpaper_mode='none'.\n" +
                "- Kullanıcı 'çubuklu' isterse pattern='verticalStripes'; 'parçalı' isterse pattern='splitHalves'.\n" +
                "- Kullanıcı GERÇEK bir kişi, futbolcu, maç anı, kulüp, stadyum, şehir, doğa, manzara, hayvan veya gerçek fotoğraf isterse, pattern='solid', wallpaper_mode='web_search' yap, search_query alanına Google Görseller için çok net İngilizce arama sorgusu yaz (ör. 'Messi goal Casillas Ronaldo kneeling'), wallpaper_prompt alanına da yedek İngilizce görsel promptu yaz.\n" +
                "- Kullanıcı hayali, sürreal, soyut, neon, siberpunk veya illüstrasyon isterse pattern='solid', wallpaper_mode='ai_generate', search_query='', wallpaper_prompt alanına detaylı dikey telefon duvar kağıdı İngilizce promptu yaz.",
            }],
          },
          contents: [{ role: "user", parts: [{ text: `Tema isteği: ${rawPrompt}` }] }],
          generationConfig: {
            responseMimeType: "application/json",
            responseSchema: {
              type: "OBJECT",
              required: ["pattern", "is_glass_mode", "wallpaper_mode", "search_query", "wallpaper_prompt", "tokens"],
              properties: {
                pattern: {
                  type: "STRING",
                  enum: ["solid", "verticalStripes", "splitHalves", "royalGoldTrim", "checkerboard", "diagonalStripes"],
                },
                is_glass_mode: { type: "BOOLEAN" },
                stripe_primary: { type: "STRING" },
                stripe_secondary: { type: "STRING" },
                wallpaper_mode: {
                  type: "STRING",
                  enum: ["none", "web_search", "ai_generate"],
                },
                search_query: { type: "STRING" },
                wallpaper_prompt: { type: "STRING" },
                tokens: {
                  type: "OBJECT",
                  required: [
                    "bgCanvas", "bgSurface", "bubbleIncoming", "bubbleOutgoing",
                    "accentPrimary", "accentSecondary", "accentHighlight",
                    "textPrimary", "textSecondary", "borderSubtle",
                  ],
                  properties: {
                    bgCanvas: { type: "STRING" },
                    bgSurface: { type: "STRING" },
                    bubbleIncoming: { type: "STRING" },
                    bubbleOutgoing: { type: "STRING" },
                    accentPrimary: { type: "STRING" },
                    accentSecondary: { type: "STRING" },
                    accentHighlight: { type: "STRING" },
                    textPrimary: { type: "STRING" },
                    textSecondary: { type: "STRING" },
                    borderSubtle: { type: "STRING" },
                  },
                },
              },
            },
          },
        }),
      },
    );

    if (!geminiRes.ok) {
      return Response.json({ error: "AI tema servisi yanıt vermedi." }, { status: 502 });
    }

    const geminiJson = await geminiRes.json();
    const rawText = geminiJson.candidates?.[0]?.content?.parts?.[0]?.text ?? "{}";
    const parsedTheme = JSON.parse(rawText);

    const wpMode = String(parsedTheme.wallpaper_mode ?? "none");
    const searchQuery = String(parsedTheme.search_query ?? "").trim();
    const wpPrompt = String(parsedTheme.wallpaper_prompt ?? "").trim();

    let wallpaperUrl: string | null = null;
    let wallpaperSource: "web" | "ai" | "none" = "none";

    const webDenenecek = sourceMode === "web" || (sourceMode === "auto" && wpMode === "web_search");
    if (webDenenecek) {
      const sorgular = [
        ifNonEmpty(searchQuery),
        ifNonEmpty(rawPrompt),
      ].filter((x): x is string => x !== null);

      for (const s of sorgular) {
        wallpaperUrl = await serperGorselAra(s);
        if (wallpaperUrl) break;
      }
      if (!wallpaperUrl) {
        for (const s of sorgular) {
          wallpaperUrl = await wikimediaGorselAra(s);
          if (wallpaperUrl) break;
        }
      }
      if (wallpaperUrl) {
        wallpaperSource = "web";
      } else if (sourceMode === "web") {
        return Response.json(
          { error: "İnternette uygun görsel bulunamadı. Lütfen farklı bir ifade deneyin." },
          { status: 404 },
        );
      }
    }

    if (!wallpaperUrl && (sourceMode === "ai" || (sourceMode === "auto" && wpMode === "ai_generate"))) {
      const finalPrompt = wpPrompt.length >= 4 ? wpPrompt : `${rawPrompt}, aesthetic vertical phone wallpaper, ultra detailed`;
      const seed = Math.floor(Math.random() * 999999);
      wallpaperUrl = `https://image.pollinations.ai/prompt/${encodeURIComponent(finalPrompt)}?width=720&height=1280&nologo=true&seed=${seed}`;
      wallpaperSource = "ai";
    }

    await supabaseAdmin
      .from("user_preferences")
      .update({
        ai_theme_daily_count: currentCount + 1,
        ai_theme_reset_date: today,
      })
      .eq("user_id", user.id);

    return Response.json({
      ...parsedTheme,
      wallpaper_url: wallpaperUrl,
      wallpaper_source: wallpaperSource,
      remaining_quota: GUNLUK_KOTA - (currentCount + 1),
      next_reset_at: nextResetAt,
    });
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});

function ifNonEmpty(s: string): string | null {
  const t = s.trim();
  return t.length >= 2 ? t : null;
}
