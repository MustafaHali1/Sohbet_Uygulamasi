// ============================================================================
// cron-dispatcher/index.ts
// Her 1 Dakikada pg_cron ile Çalışan Arka Plan İşçisi (Tek Motorlu):
// 1) Zamanlanmış mesajları yayınla (scheduled_for <= NOW)
// 2) "Bana Hatırlat" bildirimlerini Tek Bildirim Motoru ile gönder
// 3) Süreli / kaybolan mesajları temizle (expires_at <= NOW)
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { kullaniciyaBildirimDagit } from "../_shared/bildirim_motoru.ts";

Deno.serve(async (req) => {
  try {
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
    const webhookSecret = Deno.env.get("WEBHOOK_SECRET") ?? "";
    const authHeader = req.headers.get("Authorization") ?? "";
    const gelenSir = req.headers.get("x-webhook-secret") ?? "";

    const serviceAuthorized = Boolean(serviceKey && authHeader === `Bearer ${serviceKey}`);
    const webhookAuthorized = Boolean(webhookSecret && gelenSir === webhookSecret);
    if (!serviceAuthorized && !webhookAuthorized) {
      return Response.json({ error: "Yetkisiz cron çağrısı." }, { status: 401 });
    }

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      serviceKey,
    );
    const nowIso = new Date().toISOString();

    // 1. Zamanlanmış mesajları yayınla (AFTER UPDATE tetikleyicisi otomatik push atar)
    const { data: published } = await supabaseAdmin
      .from("messages")
      .update({ scheduled_for: null, created_at: nowIso })
      .not("scheduled_for", "is", null)
      .lte("scheduled_for", nowIso)
      .select("id");

    // 2. "Bana Hatırlat" bildirimlerini Tek Merkezli Motorla gönder
    const { data: reminders } = await supabaseAdmin
      .from("message_reminders")
      .select("id, user_id, room_id, message_id")
      .eq("is_sent", false)
      .lte("remind_at", nowIso)
      .limit(100);

    let reminded = 0;
    for (const rem of reminders ?? []) {
      await kullaniciyaBildirimDagit(supabaseAdmin, {
        hedefKullaniciId: rem.user_id,
        olay: "reminder",
        odaId: String(rem.room_id),
        mesajId: String(rem.message_id),
        rota: `/rooms/${rem.room_id}?msg=${rem.message_id}`,
        baslik: "Hatırlatma",
        icerik: "İşaretlediğiniz mesaj veya dosya için hatırlatma zamanı geldi.",
        kanalId: "channel_reminders",
        sessiziEzebilir: true,
      });

      await supabaseAdmin
        .from("message_reminders")
        .update({ is_sent: true })
        .eq("id", rem.id);
      reminded++;
    }

    // 3. Süresi dolan mesajların Storage dosyalarını ve kayıtlarını temizle
    const { data: expiredMessages } = await supabaseAdmin
      .from("messages")
      .select("id")
      .not("expires_at", "is", null)
      .lte("expires_at", nowIso)
      .limit(200);

    let purged = 0;
    if (expiredMessages && expiredMessages.length > 0) {
      const expiredIds = expiredMessages.map((m) => m.id);
      const { data: attachments } = await supabaseAdmin
        .from("message_attachments")
        .select("storage_path")
        .in("message_id", expiredIds);

      if (attachments && attachments.length > 0) {
        const paths = attachments.map((a) => a.storage_path);
        await supabaseAdmin.storage.from("chat-media").remove(paths);
      }

      await supabaseAdmin.from("messages").delete().in("id", expiredIds);
      purged = expiredIds.length;
    }

    return Response.json({
      published: published?.length ?? 0,
      reminded,
      purged,
    });
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});
