// ============================================================================
// send-push-notification/index.ts
// Database Webhook (messages INSERT) -> FCM HTTP v1 Bildirim Dağıtıcısı
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { gonderFcmBildirimi } from "../_shared/fcm_v1.ts";

function formatMesajOzeti(type: string, content: string | null): string {
  switch (type) {
    case "voice":
      return "Sesli mesaj";
    case "video_note":
      return "Görüntülü mesaj";
    case "media":
      return "Fotoğraf / Medya";
    case "file":
      return "Dosya paylaştı";
    case "poll":
      return "Yeni anket";
    case "checklist":
      return "Ortak kontrol listesi";
    case "event":
      return "Yeni etkinlik kartı";
    case "doodle":
      return "Çizim gönderdi";
    default:
      return (content ?? "Yeni mesaj").slice(0, 120);
  }
}

Deno.serve(async (req) => {
  try {
    // OWASP / Supabase Güvenlik: Dışarıdan yetkisiz webhook tetiklemesini engelle
    const beklenenSir = Deno.env.get("WEBHOOK_SECRET");
    const gelenSir = req.headers.get("x-webhook-secret");
    if (beklenenSir && gelenSir !== beklenenSir) {
      return Response.json({ error: "Yetkisiz webhook isteği." }, { status: 401 });
    }

    const payload = await req.json();
    const eventType: string = payload.event_type ?? "message";
    const record = payload.record;
    if (!record) {
      return Response.json({ skipped: true });
    }

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );

    // 1. GELEN GRUP DAVETİ BİLDİRİMİ
    if (eventType === "room_invitation") {
      const [{ data: room }, { data: inviter }, { data: devices }] = await Promise.all([
        supabaseAdmin.from("rooms").select("name").eq("id", record.room_id).single(),
        supabaseAdmin.from("profiles").select("display_name, username").eq("id", record.invited_by).single(),
        supabaseAdmin.from("user_devices").select("fcm_token").eq("user_id", record.invited_user_id),
      ]);
      const inviterName = inviter?.display_name || inviter?.username || "Bir yönetici";
      const roomName = room?.name || "Grup";
      let sent = 0;
      for (const d of devices ?? []) {
        const res = await gonderFcmBildirimi({
          fcmToken: d.fcm_token,
          title: "Yeni Grup Daveti",
          body: `${inviterName} seni "${roomName}" grubuna davet etti`,
          channelId: "channel_group_messages",
          data: { route: "/requests", room_id: String(record.room_id) },
        });
        if (res.basarili) sent++;
      }
      return Response.json({ event: "room_invitation", sent });
    }

    // 2. ODA KATILIM İSTEĞİ BİLDİRİMİ (Kurucu & Yöneticilere)
    if (eventType === "join_request") {
      const [{ data: room }, { data: requester }, { data: admins }] = await Promise.all([
        supabaseAdmin.from("rooms").select("name").eq("id", record.room_id).single(),
        supabaseAdmin.from("profiles").select("display_name, username").eq("id", record.user_id).single(),
        supabaseAdmin
          .from("room_members")
          .select("user_id")
          .eq("room_id", record.room_id)
          .in("role", ["owner", "admin"]),
      ]);
      const reqName = requester?.display_name || requester?.username || "Bir kullanıcı";
      const roomName = room?.name || "Grup";
      let sent = 0;
      for (const a of admins ?? []) {
        const { data: devices } = await supabaseAdmin
          .from("user_devices")
          .select("fcm_token")
          .eq("user_id", a.user_id);
        for (const d of devices ?? []) {
          const res = await gonderFcmBildirimi({
            fcmToken: d.fcm_token,
            title: `${roomName} • Katılım İsteği`,
            body: `${reqName} gruba katılmak için izin istiyor`,
            channelId: "channel_group_messages",
            data: { route: "/requests", room_id: String(record.room_id) },
          });
          if (res.basarili) sent++;
        }
      }
      return Response.json({ event: "join_request", sent });
    }

    if (record.is_silent || record.scheduled_for || record.type === "system") {
      return Response.json({ skipped: true });
    }

    const [{ data: room }, { data: sender }, { data: members }] = await Promise.all([
      supabaseAdmin.from("rooms").select("id, type, name").eq("id", record.room_id).single(),
      supabaseAdmin.from("profiles").select("display_name").eq("id", record.sender_id).single(),
      supabaseAdmin
        .from("room_members")
        .select("user_id, muted_until")
        .eq("room_id", record.room_id)
        .neq("user_id", record.sender_id),
    ]);

    if (!room || !members || members.length === 0) {
      return Response.json({ sent: 0, failed: 0, pruned: 0 });
    }

    const mentions: string[] = record.metadata?.mentions ?? [];
    const nowIso = new Date().toISOString();
    let sent = 0;
    let failed = 0;
    let pruned = 0;

    for (const member of members) {
      const [{ data: blocked }, { data: prefs }, { data: devices }] = await Promise.all([
        supabaseAdmin
          .from("blocked_users")
          .select("blocker_id")
          .eq("blocker_id", member.user_id)
          .eq("blocked_id", record.sender_id)
          .maybeSingle(),
        supabaseAdmin
          .from("user_preferences")
          .select("notification_settings")
          .eq("user_id", member.user_id)
          .single(),
        supabaseAdmin
          .from("user_devices")
          .select("fcm_token")
          .eq("user_id", member.user_id),
      ]);

      if (blocked || !devices || devices.length === 0) continue;

      const notifPrefs = prefs?.notification_settings ?? {};
      const isMentioned = mentions.includes(member.user_id) || mentions.includes("all");
      const isMuted = member.muted_until && member.muted_until > nowIso;

      if (isMuted && !(isMentioned && notifPrefs.mention_override_mute !== false)) {
        continue;
      }

      const channelId = isMentioned
        ? "channel_mentions"
        : room.type === "direct"
          ? "channel_direct_messages"
          : "channel_group_messages";

      const hidePreview = Boolean(notifPrefs.hide_lockscreen_preview);
      const senderName = sender?.display_name ?? "Kullanıcı";
      const title = hidePreview
        ? "Yeni Bildirim"
        : room.type === "group"
          ? `${room.name ?? "Grup"} • ${senderName}`
          : senderName;
      const body = hidePreview
        ? "Yeni mesaj"
        : formatMesajOzeti(record.type, record.content);

      for (const dev of devices) {
        const res = await gonderFcmBildirimi(supabaseAdmin, {
          fcmToken: dev.fcm_token,
          title,
          body,
          channelId,
          roomId: room.id,
          messageId: record.id,
          eventType: "new_message",
        });
        if (res === "sent") sent++;
        else if (res === "pruned") pruned++;
        else failed++;
      }
    }

    return Response.json({ sent, failed, pruned });
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});
