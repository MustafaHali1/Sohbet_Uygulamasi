// ============================================================================
// send-push-notification/index.ts
// Tüm Veritabanı Tetikleyicileri -> Tek Merkezli Bildirim Motoru
// ============================================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import {
  formatMesajOzeti,
  kullaniciyaBildirimDagit,
} from "../_shared/bildirim_motoru.ts";

Deno.serve(async (req) => {
  try {
    const beklenenSir = Deno.env.get("WEBHOOK_SECRET");
    const gelenSir = req.headers.get("x-webhook-secret");
    if (beklenenSir && gelenSir !== beklenenSir) {
      return Response.json({ error: "Yetkisiz webhook isteği." }, { status: 401 });
    }

    const payload = await req.json();
    const eventType: string = payload.event_type ?? "message";
    const record = payload.record;
    if (!record) return Response.json({ skipped: true });

    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );

    let toplam = { sent: 0, failed: 0, pruned: 0 };
    const topla = (r: { sent: number; failed: number; pruned: number }) => {
      toplam.sent += r.sent;
      toplam.failed += r.failed;
      toplam.pruned += r.pruned;
    };

    // 1. GELEN GRUP DAVETİ
    if (eventType === "room_invitation") {
      const [{ data: room }, { data: inviter }] = await Promise.all([
        supabaseAdmin.from("rooms").select("name").eq("id", record.room_id).single(),
        supabaseAdmin.from("profiles").select("display_name, username").eq("id", record.invited_by).single(),
      ]);
      const inviterName = inviter?.display_name || inviter?.username || "Bir yönetici";
      const roomName = room?.name || "Grup";
      topla(
        await kullaniciyaBildirimDagit(supabaseAdmin, {
          hedefKullaniciId: record.invited_user_id,
          gonderenId: record.invited_by,
          olay: "room_invitation",
          odaId: String(record.room_id),
          rota: "/requests",
          baslik: "Yeni Grup Daveti",
          icerik: `${inviterName} seni "${roomName}" grubuna davet etti`,
          kanalId: "channel_invitations",
        }),
      );
      return Response.json({ event: eventType, ...toplam });
    }

    // 2. ODA KATILIM İSTEĞİ (Kurucu & Yöneticilere)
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
      for (const a of admins ?? []) {
        topla(
          await kullaniciyaBildirimDagit(supabaseAdmin, {
            hedefKullaniciId: a.user_id,
            gonderenId: record.user_id,
            olay: "join_request",
            odaId: String(record.room_id),
            rota: "/requests",
            baslik: `${roomName} • Katılım İsteği`,
            icerik: `${reqName} gruba katılmak için izin istiyor`,
            kanalId: "channel_invitations",
          }),
        );
      }
      return Response.json({ event: eventType, ...toplam });
    }

    // 3. KATILIM İSTEĞİ ONAYLANDI
    if (eventType === "join_approved") {
      const { data: room } = await supabaseAdmin
        .from("rooms")
        .select("name")
        .eq("id", record.room_id)
        .single();
      const roomName = room?.name || "Grup";
      topla(
        await kullaniciyaBildirimDagit(supabaseAdmin, {
          hedefKullaniciId: record.user_id,
          olay: "join_approved",
          odaId: String(record.room_id),
          rota: `/rooms/${record.room_id}`,
          baslik: "İsteğin Onaylandı",
          icerik: `"${roomName}" grubuna katılım isteğin kabul edildi`,
          kanalId: "channel_invitations",
        }),
      );
      return Response.json({ event: eventType, ...toplam });
    }

    // 4. MESAJA EMOJİ TEPKİSİ
    if (eventType === "reaction") {
      const [{ data: msg }, { data: reactor }] = await Promise.all([
        supabaseAdmin
          .from("messages")
          .select("id, room_id, sender_id, content")
          .eq("id", record.message_id)
          .single(),
        supabaseAdmin
          .from("profiles")
          .select("display_name, username")
          .eq("id", record.user_id)
          .single(),
      ]);
      if (!msg || msg.sender_id === record.user_id) {
        return Response.json({ skipped: true });
      }
      const reactorName = reactor?.display_name || reactor?.username || "Bir üye";
      topla(
        await kullaniciyaBildirimDagit(supabaseAdmin, {
          hedefKullaniciId: msg.sender_id,
          gonderenId: record.user_id,
          olay: "reaction",
          odaId: String(msg.room_id),
          mesajId: String(msg.id),
          rota: `/rooms/${msg.room_id}?msg=${msg.id}`,
          baslik: `${reactorName} tepki verdi`,
          icerik: `Mesajına ${record.emoji} bıraktı`,
          kanalId: "channel_reactions",
        }),
      );
      return Response.json({ event: eventType, ...toplam });
    }

    // 5. DÜRTME (NUDGE)
    if (eventType === "nudge") {
      const [{ data: room }, { data: sender }, { data: members }] = await Promise.all([
        supabaseAdmin.from("rooms").select("type, name").eq("id", record.room_id).single(),
        supabaseAdmin.from("profiles").select("display_name, username").eq("id", record.sender_id).single(),
        record.target_user_id
          ? Promise.resolve({ data: [{ user_id: record.target_user_id }] })
          : supabaseAdmin
              .from("room_members")
              .select("user_id")
              .eq("room_id", record.room_id)
              .neq("user_id", record.sender_id),
      ]);
      const senderName = sender?.display_name || sender?.username || "Bir üye";
      const baslik = room?.type === "group" ? `${room.name ?? "Grup"} • ${senderName}` : senderName;
      for (const m of members ?? []) {
        topla(
          await kullaniciyaBildirimDagit(supabaseAdmin, {
            hedefKullaniciId: m.user_id,
            gonderenId: record.sender_id,
            olay: "nudge",
            odaId: String(record.room_id),
            rota: `/rooms/${record.room_id}`,
            baslik,
            icerik: `${senderName} seni dürttü!`,
            kanalId: "channel_mentions",
            sessiziEzebilir: true,
          }),
        );
      }
      return Response.json({ event: eventType, ...toplam });
    }

    // 6. MESAJ / BAHSETME / ALT TARTIŞMA YANITI
    if (record.is_silent || record.scheduled_for || record.type === "system") {
      return Response.json({ skipped: true });
    }

    const [{ data: room }, { data: sender }, { data: members }] = await Promise.all([
      supabaseAdmin.from("rooms").select("id, type, name").eq("id", record.room_id).single(),
      supabaseAdmin.from("profiles").select("display_name, username").eq("id", record.sender_id).single(),
      supabaseAdmin
        .from("room_members")
        .select("user_id")
        .eq("room_id", record.room_id)
        .neq("user_id", record.sender_id),
    ]);

    if (!room || !members || members.length === 0) {
      return Response.json({ sent: 0, failed: 0, pruned: 0 });
    }

    const senderName = sender?.display_name || sender?.username || "Kullanıcı";
    const mentions: string[] = record.metadata?.mentions ?? [];
    const threadRootId = record.thread_root_id as string | null;
    const ozet = formatMesajOzeti(record.type, record.content);

    for (const member of members) {
      const isMentioned = mentions.includes(member.user_id) || mentions.includes("all");
      const olay = isMentioned
        ? "mention"
        : threadRootId
          ? "thread_reply"
          : room.type === "direct"
            ? "direct_message"
            : "group_message";

      const kanalId = isMentioned
        ? "channel_mentions"
        : room.type === "direct"
          ? "channel_direct_messages"
          : "channel_group_messages";

      const baslik = threadRootId
        ? `Alt Tartışma • ${senderName}`
        : isMentioned && room.type === "group"
          ? `${room.name ?? "Grup"} (@Bahsetme)`
          : room.type === "group"
            ? `${room.name ?? "Grup"} • ${senderName}`
            : senderName;

      const rota = threadRootId
        ? `/rooms/${room.id}/thread/${threadRootId}`
        : `/rooms/${room.id}?msg=${record.id}`;

      topla(
        await kullaniciyaBildirimDagit(supabaseAdmin, {
          hedefKullaniciId: member.user_id,
          gonderenId: record.sender_id,
          olay,
          odaId: room.id,
          mesajId: record.id,
          rota,
          baslik,
          icerik: isMentioned ? `${senderName} senden bahsetti: ${ozet}` : ozet,
          kanalId,
          sessiziEzebilir: isMentioned,
        }),
      );
    }

    return Response.json(toplam);
  } catch (err) {
    return Response.json({ error: String(err) }, { status: 500 });
  }
});
