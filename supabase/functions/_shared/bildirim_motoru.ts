// ============================================================================
// _shared/bildirim_motoru.ts
// TEK MERKEZLİ BİLDİRİM MOTORU (Single Source of Truth)
// Tüm 11 olay tipinin başlık, içerik, kanal, rota ve filtre kuralları burada
// tanımlanır. Yeni bir bildirim eklendiğinde yalnızca bu dosya güncellenir.
// ============================================================================

import { SupabaseClient } from "https://esm.sh/@supabase/supabase-js@2";
import { gonderFcmBildirimi } from "./fcm_v1.ts";

export type BildirimOlayKodu =
  | "direct_message"
  | "group_message"
  | "mention"
  | "thread_reply"
  | "reaction"
  | "nudge"
  | "room_invitation"
  | "join_request"
  | "join_approved"
  | "reminder";

export interface BildirimGonderimParam {
  hedefKullaniciId: string;
  gonderenId?: string;
  olay: BildirimOlayKodu;
  odaId: string;
  mesajId?: string;
  rota: string;
  baslik: string;
  icerik: string;
  kanalId: string;
  sessiziEzebilir?: boolean;
}

export function formatMesajOzeti(type: string, content: string | null): string {
  switch (type) {
    case "voice":
    case "audio":
      return "Sesli mesaj";
    case "video_note":
      return "Dairesel video notu";
    case "media":
      return "Fotoğraf / Medya";
    case "file":
      return content ? `Dosya: ${content.slice(0, 80)}` : "Dosya paylaştı";
    case "poll":
      return content ? `Anket: ${content.slice(0, 80)}` : "Yeni anket";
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

function kategoriIzniAcikMi(
  olay: BildirimOlayKodu,
  ayarlar: Record<string, unknown>,
): boolean {
  switch (olay) {
    case "direct_message":
      return ayarlar.direct_enabled !== false;
    case "group_message":
    case "thread_reply":
      return ayarlar.group_enabled !== false;
    case "mention":
    case "nudge":
      return ayarlar.mentions_enabled !== false;
    case "reaction":
      return ayarlar.reactions_enabled !== false;
    case "room_invitation":
    case "join_request":
    case "join_approved":
      return ayarlar.invitations_enabled !== false;
    case "reminder":
      return ayarlar.reminders_enabled !== false;
  }
}

/**
 * Tek kapıdan filtreleme + bildirim dağıtımı:
 * 1. Engelleme (blocked_users)
 * 2. Kullanıcı bildirim tercihleri (notification_settings)
 * 3. Oda sessize alma (muted_until) + @bahsetme istisnası
 * 4. Kilit ekranında içerik gizleme (hide_lockscreen_preview)
 * 5. Cihaz tokenlarına FCM HTTP v1 gönderimi + rozet sayısı
 */
export async function kullaniciyaBildirimDagit(
  supabaseAdmin: SupabaseClient,
  p: BildirimGonderimParam,
): Promise<{ sent: number; failed: number; pruned: number }> {
  const nowIso = new Date().toISOString();

  const [blockedRes, prefsRes, memberRes, devicesRes] = await Promise.all([
    p.gonderenId
      ? supabaseAdmin
          .from("blocked_users")
          .select("blocker_id")
          .eq("blocker_id", p.hedefKullaniciId)
          .eq("blocked_id", p.gonderenId)
          .maybeSingle()
      : Promise.resolve({ data: null }),
    supabaseAdmin
      .from("user_preferences")
      .select("notification_settings")
      .eq("user_id", p.hedefKullaniciId)
      .maybeSingle(),
    p.odaId
      ? supabaseAdmin
          .from("room_members")
          .select("muted_until")
          .eq("room_id", p.odaId)
          .eq("user_id", p.hedefKullaniciId)
          .maybeSingle()
      : Promise.resolve({ data: null }),
    supabaseAdmin
      .from("user_devices")
      .select("fcm_token")
      .eq("user_id", p.hedefKullaniciId),
  ]);

  if (blockedRes.data) return { sent: 0, failed: 0, pruned: 0 };
  const devices = devicesRes.data ?? [];
  if (devices.length === 0) return { sent: 0, failed: 0, pruned: 0 };

  const ayarlar =
    (prefsRes.data?.notification_settings as Record<string, unknown> | null) ??
    {};

  if (!kategoriIzniAcikMi(p.olay, ayarlar)) {
    return { sent: 0, failed: 0, pruned: 0 };
  }

  const mutedUntil = memberRes.data?.muted_until as string | null | undefined;
  const isMuted = Boolean(mutedUntil && mutedUntil > nowIso);
  if (
    isMuted &&
    !(p.sessiziEzebilir && ayarlar.mention_override_mute !== false)
  ) {
    return { sent: 0, failed: 0, pruned: 0 };
  }

  const hidePreview = Boolean(ayarlar.hide_lockscreen_preview);
  const soundEnabled = ayarlar.sound_enabled !== false;
  const finalTitle = hidePreview ? "Sohbet" : p.baslik;
  const finalBody = hidePreview ? "Yeni bildirim" : p.icerik;

  let sent = 0;
  let failed = 0;
  let pruned = 0;

  for (const dev of devices) {
    const res = await gonderFcmBildirimi(supabaseAdmin, {
      fcmToken: dev.fcm_token,
      title: finalTitle,
      body: finalBody,
      channelId: p.kanalId,
      roomId: p.odaId,
      messageId: p.mesajId,
      route: p.rota,
      eventType: p.olay,
      badgeCount: 1,
      timestampMs: Date.now(),
      soundEnabled,
    });
    if (res === "sent") sent++;
    else if (res === "pruned") pruned++;
    else failed++;
  }

  return { sent, failed, pruned };
}
