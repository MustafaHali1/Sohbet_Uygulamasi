// ============================================================================
// cron-dispatcher/index.ts
// Her 1 Dakikada pg_cron ile Çalışan Arka Plan İşçisi:
// 1) Zamanlanmış mesajları yayınla (scheduled_for <= NOW)
// 2) "Bana Hatırlat" bildirimlerini gönder (remind_at <= NOW)
// 3) Süreli / kaybolan mesajları ve Storage dosyalarını temizle (expires_at <= NOW)
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { gonderFcmBildirimi } from "../_shared/fcm_v1.ts";

Deno.serve(async (req) => {
  try {
    // Yalnızca pg_cron / service_role iç çağrılarına izin ver
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
    const authHeader = req.headers.get("Authorization") ?? "";
    if (!serviceKey || authHeader !== `Bearer ${serviceKey}`) {
      return Response.json({ error: "Yetkisiz cron çağrısı." }, { status: 401 });
    }

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );
    const nowIso = new Date().toISOString();

    // 1. Zamanlanmış mesajları yayınla
    const { data: published } = await supabaseAdmin
      .from("messages")
      .update({ scheduled_for: null, created_at: nowIso })
      .not("scheduled_for", "is", null)
      .lte("scheduled_for", nowIso)
      .select("id");

    // 2. "Bana Hatırlat" bildirimlerini gönder
    const { data: reminders } = await supabaseAdmin
      .from("message_reminders")
      .select("id, user_id, room_id, message_id")
      .eq("is_sent", false)
      .lte("remind_at", nowIso)
      .limit(100);

    let reminded = 0;
    for (const rem of reminders ?? []) {
      const { data: devices } = await supabaseAdmin
        .from("user_devices")
        .select("fcm_token")
        .eq("user_id", rem.user_id);

      for (const dev of devices ?? []) {
        await gonderFcmBildirimi(supabaseAdmin, {
          fcmToken: dev.fcm_token,
          title: "Hatırlatma",
          body: "İşaretlediğiniz mesaj/dosya için hatırlatma zamanı geldi.",
          channelId: "channel_reminders",
          roomId: rem.room_id,
          messageId: rem.message_id,
          eventType: "reminder",
        });
      }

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
