// ============================================================================
// generate-ai-theme/index.ts
// AI Tema Stüdyosu — Gemini 2.5 Flash Structured JSON + Günlük 5 Kota
// Kural 7: GEMINI_API_KEY yalnızca Supabase Secrets ortamında saklanır.
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const GUNLUK_KOTA = 5;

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
    if (rawPrompt.length < 2 || rawPrompt.length > 120) {
      return Response.json({ error: "Tema açıklaması 2 ile 120 karakter arasında olmalıdır." }, { status: 400 });
    }

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );

    const today = new Date().toISOString().slice(0, 10);
    const { data: prefs } = await supabaseAdmin
      .from("user_preferences")
      .select("ai_theme_daily_count, ai_theme_reset_date")
      .eq("user_id", user.id)
      .single();

    const currentCount = prefs?.ai_theme_reset_date === today ? (prefs.ai_theme_daily_count ?? 0) : 0;
    if (currentCount >= GUNLUK_KOTA) {
      return Response.json({ error: "Günlük AI tema üretim limitine (5/5) ulaştınız." }, { status: 429 });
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
                "Kullanıcının isteğine göre WCAG AA (>=4.5:1) kontrastlı 10 HEX renk tokenı, desen tipi ve gerekirse duvar kağıdı görsel açıklaması üret.\n" +
                "KURALLAR:\n" +
                "- Kullanıcı 'kareli' / 'damalı' / 'checkerboard' (ör. kareli Barca) isterse pattern='checkerboard', stripe_primary ve stripe_secondary renklerini seç, wallpaper_prompt=''.\n" +
                "- Kullanıcı 'çapraz' / 'diyagonal' isterse pattern='diagonalStripes', wallpaper_prompt=''.\n" +
                "- Kullanıcı 'çubuklu' isterse pattern='verticalStripes'; 'parçalı' isterse pattern='splitHalves'.\n" +
                "- Kullanıcı bir FOTOĞRAF, MANZARA, DOĞA, AĞAÇ, KİŞİ, FUTBOLCU, STADYUM, ŞEHİR, UZAY, ARABA veya GÖRSEL isterse (ör. 'ağaç foto', 'Messi', 'gece ormanı'), pattern='solid' yap, wallpaper_prompt alanına o konuyu anlatan kaliteli, dikey telefon duvar kağıdı için detaylı İNGİLİZCE prompt yaz (ör. 'cinematic dark vertical phone wallpaper of ancient glowing pine trees in misty night forest, ultra detailed, aesthetic moody lighting') ve o görselle uyumlu koyu/okunaklı 10 HEX renk üret.",
            }],
          },
          contents: [{ role: "user", parts: [{ text: `Tema isteği: ${rawPrompt}` }] }],
          generationConfig: {
            responseMimeType: "application/json",
            responseSchema: {
              type: "OBJECT",
              required: ["pattern", "is_glass_mode", "wallpaper_prompt", "tokens"],
              properties: {
                pattern: {
                  type: "STRING",
                  enum: ["solid", "verticalStripes", "splitHalves", "royalGoldTrim", "checkerboard", "diagonalStripes"],
                },
                is_glass_mode: { type: "BOOLEAN" },
                stripe_primary: { type: "STRING" },
                stripe_secondary: { type: "STRING" },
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

    const wpPrompt = String(parsedTheme.wallpaper_prompt ?? "").trim();
    const seed = Math.floor(Math.random() * 999999);
    const wallpaperUrl = wpPrompt.length >= 4
      ? `https://image.pollinations.ai/prompt/${encodeURIComponent(wpPrompt)}?width=720&height=1280&nologo=true&seed=${seed}`
      : null;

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
      remaining_quota: GUNLUK_KOTA - (currentCount + 1),
    });
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});
