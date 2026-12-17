import 'dart:async';

import 'package:flutter/services.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Odadaki bir üyenin canlı Presence aktivitesi.
enum CanliAktivite { bosta, yaziyor, sesKaydediyor, videoKaydediyor, dosyaYukluyor }

/// Dürt (Ping/Nudge) spam koruma zamanlayıcısı (10 sn cooldown — Bölüm 6.1).
class DurtmeBeklemeSuresi {
  /// [DurtmeBeklemeSuresi] oluşturur.
  DurtmeBeklemeSuresi({
    Duration beklemeSuresi = const Duration(seconds: 10),
    DateTime Function()? saatSaglayici,
  })  : _bekleme = beklemeSuresi,
        _saat = saatSaglayici ?? DateTime.now;

  final Duration _bekleme;
  final DateTime Function() _saat;
  DateTime? _sonDurtme;

  /// Yeni dürtme gönderilmesine izin verilip verilmediğini kontrol eder ve
  /// izinliyse zaman damgasını günceller.
  Sonuc<void> kontrolEtVeKaydet() {
    final simdi = _saat();
    if (_sonDurtme != null) {
      final gecen = simdi.difference(_sonDurtme!);
      if (gecen < _bekleme) {
        final kalan = (_bekleme - gecen).inSeconds + 1;
        return Basarisiz(
          KotaAsimHatasi('Tekrar dürtmek için $kalan saniye bekleyin.'),
        );
      }
    }
    _sonDurtme = simdi;
    return const Basarili(null);
  }
}

/// M5 & M7 — Oda Bazlı 3 Kanallı Supabase Realtime Yöneticisi.
///
/// 1. `Postgres Changes`: Mesaj/tepki/liste değişimlerini dinler.
/// 2. `Presence`: Çevrimiçi üyeler, süreli durum barı ve yazıyor göstergesi
///    (`400ms` debounce / `3000ms` otomatik sönme).
/// 3. `Broadcast`: "Dürt (Ping/Nudge)" titreşimi (10 sn anti-spam cooldown).
class RealtimeOdaYoneticisi {
  /// [RealtimeOdaYoneticisi] oluşturur.
  RealtimeOdaYoneticisi({
    required SupabaseClient istemci,
    DurtmeBeklemeSuresi? durtmeSayaci,
  })  : _istemci = istemci,
        _durtmeSayaci = durtmeSayaci ?? DurtmeBeklemeSuresi();

  final SupabaseClient _istemci;
  final DurtmeBeklemeSuresi _durtmeSayaci;

  RealtimeChannel? _aktifKanal;
  Timer? _yaziyorSondurmeZamanlayici;
  DateTime? _sonPresenceGonderimi;

  /// Belirtilen oda için Realtime + Presence + Broadcast aboneliğini başlatır.
  void odayaBaglan({
    required String odaId,
    required String kullaniciId,
    required void Function(Map<String, dynamic> yeniSatir) yeniMesajGeldi,
    required void Function(String gonderenId) durtmeGeldi,
    required void Function(List<Map<String, dynamic>> aktifUyeler) presenceGuncellendi,
    VoidCallback? tikGuncellendi,
  }) {
    unawaited(odadanAyril());

    final kanal = _istemci.channel('room:$odaId');
    kanal
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'room_id',
            value: odaId,
          ),
          callback: (payload) => yeniMesajGeldi(payload.newRecord),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'messages',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'room_id',
            value: odaId,
          ),
          callback: (payload) => yeniMesajGeldi(payload.newRecord),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'message_receipts',
          callback: (_) => tikGuncellendi?.call(),
        )
        .onBroadcast(
          event: 'nudge',
          callback: (payload) {
            final hedef = payload['to_id'] as String?;
            final gonderen = payload['from_id'] as String?;
            if (hedef == kullaniciId && gonderen != null) {
              unawaited(HapticFeedback.mediumImpact());
              durtmeGeldi(gonderen);
            }
          },
        )
        .onPresenceSync((_) {
          final tumDurumlar = kanal.presenceState();
          final liste = <Map<String, dynamic>>[];
          for (final grup in tumDurumlar) {
            for (final p in grup.presences) {
              liste.add(p.payload);
            }
          }
          presenceGuncellendi(liste);
        })
        .subscribe((durum, [_]) async {
          if (durum == RealtimeSubscribeStatus.subscribed) {
            await kanal.track({
              'user_id': kullaniciId,
              'activity': 'idle',
            });
          }
        });

    _aktifKanal = kanal;
  }

  /// Yazıyor / ses / video / dosya aktivitesini `400ms` debounce ve `3000ms`
  /// otomatik sönme kuralıyla yayınlar.
  Future<void> aktiviteBildir({
    required String kullaniciId,
    required CanliAktivite aktivite,
    String? durumMetni,
  }) async {
    final kanal = _aktifKanal;
    if (kanal == null) return;

    final simdi = DateTime.now();
    if (aktivite != CanliAktivite.bosta &&
        _sonPresenceGonderimi != null &&
        simdi.difference(_sonPresenceGonderimi!).inMilliseconds < 400) {
      return;
    }
    _sonPresenceGonderimi = simdi;

    await kanal.track({
      'user_id': kullaniciId,
      'activity': _aktiviteMetni(aktivite),
      if (durumMetni != null) 'status_text': durumMetni,
    });

    _yaziyorSondurmeZamanlayici?.cancel();
    if (aktivite != CanliAktivite.bosta) {
      _yaziyorSondurmeZamanlayici = Timer(const Duration(seconds: 3), () {
        unawaited(
          aktiviteBildir(
            kullaniciId: kullaniciId,
            aktivite: CanliAktivite.bosta,
            durumMetni: durumMetni,
          ),
        );
      });
    }
  }

  /// Odadaki bir üyeye 10 saniye cooldown korumalı "Dürt (Ping)" yollar.
  /// Hem canlı oda yayını hem kapalıyken FCM push gitmesi için `room_nudges`
  /// tablosuna kayıt ekler.
  Future<Sonuc<void>> uyeyiDurt({
    required String odaId,
    required String gonderenId,
    required String hedefKullaniciId,
  }) async {
    final kontrol = _durtmeSayaci.kontrolEtVeKaydet();
    if (kontrol is Basarisiz<void>) return kontrol;

    final kanal = _aktifKanal;
    if (kanal != null) {
      await kanal.sendBroadcastMessage(
        event: 'nudge',
        payload: {'from_id': gonderenId, 'to_id': hedefKullaniciId},
      );
    }

    try {
      await _istemci.from('room_nudges').insert({
        'room_id': odaId,
        'sender_id': gonderenId,
        'target_user_id': hedefKullaniciId,
      });
    } on Object {
      // Realtime iletildiyse dürtme akışını engelleme.
    }
    return const Basarili(null);
  }

  /// Oda kapandığında kanalı ve zamanlayıcıları temizler (bellek sızıntısı = 0).
  Future<void> odadanAyril() async {
    _yaziyorSondurmeZamanlayici?.cancel();
    _yaziyorSondurmeZamanlayici = null;
    if (_aktifKanal != null) {
      await _istemci.removeChannel(_aktifKanal!);
      _aktifKanal = null;
    }
  }

  String _aktiviteMetni(CanliAktivite a) => switch (a) {
        CanliAktivite.bosta => 'idle',
        CanliAktivite.yaziyor => 'typing',
        CanliAktivite.sesKaydediyor => 'recording_audio',
        CanliAktivite.videoKaydediyor => 'recording_video',
        CanliAktivite.dosyaYukluyor => 'uploading',
      };
}
