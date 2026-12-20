import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/senkronizasyon_motoru.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/istemci_kimlik_uretici.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Outbox kuyruğundaki kayıtları Supabase PostgreSQL'e idempotent olarak
/// gönderen somut gönderici.
class SupabaseUzakSenkronGonderici implements UzakSenkronGonderici {
  /// [SupabaseUzakSenkronGonderici] oluşturur.
  const SupabaseUzakSenkronGonderici(this._istemci);

  final SupabaseClient _istemci;

  @override
  Future<Sonuc<String>> gonder({
    required String varlikKimligi,
    required String varlikTuru,
    required String islem,
    required Map<String, dynamic> yuk,
  }) async {
    try {
      if (varlikTuru == 'message') {
        final satir = await _istemci
            .from('messages')
            .upsert(yuk, onConflict: 'client_message_id')
            .select('id')
            .single();
        return Basarili(satir['id'] as String);
      }
      return Basarili(varlikKimligi);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }
}

/// M3 — Offline-First Mesajlaşma, Cursor Pagination, Tepki, Okundu, View-Once
/// ve "Bana Hatırlat" Deposu.
class SupabaseSohbetDeposu implements SohbetDeposu {
  /// [SupabaseSohbetDeposu] oluşturur.
  SupabaseSohbetDeposu({
    required SupabaseClient istemci,
    required UygulamaVeritabani yerelVeritabani,
    required SenkronizasyonMotoru senkronizasyonMotoru,
    IstemciKimlikUretici kimlikUretici = const IstemciKimlikUretici(),
  })  : _istemci = istemci,
        _yerelVeritabani = yerelVeritabani,
        _senkronMotoru = senkronizasyonMotoru,
        _kimlikUretici = kimlikUretici;

  final SupabaseClient _istemci;
  final UygulamaVeritabani _yerelVeritabani;
  final SenkronizasyonMotoru _senkronMotoru;
  final IstemciKimlikUretici _kimlikUretici;

  @override
  Stream<List<MesajModeli>> mesajlariIzle(String odaId, {int limit = 30}) {
    return _yerelVeritabani
        .odaMesajlariniIzle(odaId, limit: limit)
        .map((satirlar) => satirlar.map(_yereldenMesaja).toList());
  }

  @override
  Future<Sonuc<String>> metinMesajiGonder({
    required String odaId,
    required String gonderenId,
    required String icerik,
    String? yanitlananId,
    String? altTartismaKokId,
    MesajEfekti efekt = MesajEfekti.yok,
    bool spoilerMi = false,
    bool sessizMi = false,
    DateTime? zamanlanmisTarih,
  }) async {
    final temiz = icerik.trim();
    if (temiz.isEmpty) {
      return const Basarisiz(DogrulamaHatasi('Boş mesaj gönderilemez.'));
    }

    final istemciId = _kimlikUretici.yeniKimlikUret();
    final simdi = DateTime.now().toUtc();
    final efektMetni = _efekttenMetne(efekt);

    final sunucuYuku = <String, dynamic>{
      'client_message_id': istemciId,
      'room_id': odaId,
      'sender_id': gonderenId,
      'type': 'text',
      'content': temiz,
      'reply_to_id': yanitlananId,
      'thread_root_id': altTartismaKokId,
      'effect': efektMetni,
      'is_spoiler': spoilerMi,
      'is_silent': sessizMi,
      if (zamanlanmisTarih != null)
        'scheduled_for': zamanlanmisTarih.toUtc().toIso8601String(),
    };

    try {
      await _senkronMotoru.mesajKuyrugaAlVeGonder(
        yerelMesaj: YerelMesajlarCompanion.insert(
          istemciMesajId: istemciId,
          odaId: odaId,
          gonderenId: gonderenId,
          icerik: Value(temiz),
          yanitlananId: Value(yanitlananId),
          altTartismaKokId: Value(altTartismaKokId),
          efekt: Value(efektMetni),
          spoilerMi: Value(spoilerMi),
          sessizMi: Value(sessizMi),
          olusturulmaZamani: simdi,
        ),
        sunucuYuku: sunucuYuku,
      );
      return Basarili(istemciId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<bool>> dahaEskiMesajlariYukle(String odaId) async {
    try {
      final enEski = await _yerelVeritabani.enEskiMesajZamani(odaId);
      final sorgu = _istemci
          .from('messages')
          .select()
          .eq('room_id', odaId)
          .isFilter('scheduled_for', null)
          .isFilter('thread_root_id', null);

      final filtreli = enEski != null
          ? sorgu.lt('created_at', enEski.toUtc().toIso8601String())
          : sorgu;

      final yanit = await filtreli
          .order('created_at', ascending: false)
          .limit(UygulamaSinirlari.mesajSayfaBoyutu);

      final satirlar = (yanit as List<dynamic>).cast<Map<String, dynamic>>();
      if (satirlar.isNotEmpty) {
        await _yerelVeritabani.mesajlariTopluKaydet(
          satirlar.map(_sunucudanYerele).toList(),
        );
      }
      return Basarili(satirlar.length == UygulamaSinirlari.mesajSayfaBoyutu);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mesaj metnini düzenler ("düzenlendi" damgasıyla).
  Future<Sonuc<void>> mesajDuzenle({
    required String sunucuMesajId,
    required String yeniIcerik,
  }) async {
    try {
      await _istemci.from('messages').update({
        'content': yeniIcerik.trim(),
        'edited_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', sunucuMesajId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mesajı herkesten siler (soft delete) veya yalnızca kendinden gizler.
  Future<Sonuc<void>> mesajSil({
    required String sunucuMesajId,
    required bool herkestenSil,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      if (herkestenSil) {
        final simdi = DateTime.now().toUtc();
        await _istemci.from('messages').update({
          'deleted_at': simdi.toIso8601String(),
          'content': null,
        }).eq('id', sunucuMesajId);
        await _yerelVeritabani.yerelMesajiHerkestenSilindiIsaretle(
          sunucuMesajId,
          simdi,
        );
      } else {
        await _istemci.from('message_hidden_for').upsert({
          'user_id': uid,
          'message_id': sunucuMesajId,
        });
        await _yerelVeritabani.yerelMesajiSil(sunucuMesajId);
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mesaja emoji tepkisi ekler veya varsa kaldırır.
  Future<Sonuc<void>> tepkiDegistir({
    required String sunucuMesajId,
    required String emoji,
    required bool ekle,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      if (ekle) {
        await _istemci.from('message_reactions').upsert({
          'message_id': sunucuMesajId,
          'user_id': uid,
          'emoji': emoji,
        });
      } else {
        await _istemci
            .from('message_reactions')
            .delete()
            .eq('message_id', sunucuMesajId)
            .eq('user_id', uid)
            .eq('emoji', emoji);
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mesajı yıldızlar veya odanın tepesine sabitler.
  Future<Sonuc<void>> mesajSabitle({
    required String sunucuMesajId,
    required bool sabitliMi,
  }) async {
    try {
      await _istemci
          .from('messages')
          .update({'is_pinned': sabitliMi})
          .eq('id', sunucuMesajId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir Kez Görüntüle (View-Once) medyasını atomik RPC ile tek sefer açar.
  Future<Sonuc<DateTime>> tekSeferlikMedyaAc(String sunucuMesajId) async {
    try {
      final acilisIso = await _istemci.rpc<String>(
        'rpc_open_view_once_message',
        params: {'p_message_id': sunucuMesajId},
      );
      return Basarili(DateTime.parse(acilisIso));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// "Bana Hatırlat": Belirtilen saatte kişisel FCM bildirimi planlar.
  Future<Sonuc<void>> hatirlaticiKur({
    required String odaId,
    required String sunucuMesajId,
    required DateTime hatirlatmaZamani,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      await _istemci.from('message_reminders').insert({
        'user_id': uid,
        'room_id': odaId,
        'message_id': sunucuMesajId,
        'remind_at': hatirlatmaZamani.toUtc().toIso8601String(),
      });
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Sesli mesaj, dairesel video notu, dosya veya çizim mesajı gönderir.
  Future<Sonuc<String>> ozelMesajGonder({
    required String odaId,
    required String gonderenId,
    required MesajTuru tur,
    required String icerik,
    required Map<String, dynamic> ustveri,
    String? yanitlananId,
    bool tekSeferlikMi = false,
  }) async {
    final istemciId = _kimlikUretici.yeniKimlikUret();
    final simdi = DateTime.now().toUtc();
    final turMetni = _turdenMetne(tur);

    final sunucuYuku = <String, dynamic>{
      'client_message_id': istemciId,
      'room_id': odaId,
      'sender_id': gonderenId,
      'type': turMetni,
      'content': icerik.trim(),
      'reply_to_id': yanitlananId,
      'is_view_once': tekSeferlikMi,
      'metadata': ustveri,
    };

    try {
      await _senkronMotoru.mesajKuyrugaAlVeGonder(
        yerelMesaj: YerelMesajlarCompanion.insert(
          istemciMesajId: istemciId,
          odaId: odaId,
          gonderenId: gonderenId,
          tur: Value(turMetni),
          icerik: Value(icerik.trim()),
          yanitlananId: Value(yanitlananId),
          tekSeferlikMi: Value(tekSeferlikMi),
          ustveriJson: Value(jsonEncode(ustveri)),
          olusturulmaZamani: simdi,
        ),
        sunucuYuku: sunucuYuku,
      );
      return Basarili(istemciId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Realtime `Postgres Changes` üzerinden gelen mesajı anında yerel Drift'e yazar.
  Future<void> sunucuMesajiniYereleKaydet(Map<String, dynamic> satir) async {
    if (satir['client_message_id'] == null || satir['id'] == null) return;
    await _yerelVeritabani.mesajlariTopluKaydet([_sunucudanYerele(satir)]);
  }

  String _turdenMetne(MesajTuru t) => switch (t) {
        MesajTuru.medya => 'media',
        MesajTuru.sesliMesaj => 'voice',
        MesajTuru.goruntuluMesaj => 'video_note',
        MesajTuru.dosya => 'file',
        MesajTuru.anket => 'poll',
        MesajTuru.etkinlik => 'event',
        MesajTuru.cizim => 'doodle',
        MesajTuru.sistem => 'system',
        MesajTuru.metin => 'text',
      };

  /// Mesajı kullanıcının kişisel Yıldızlı Mesajlar listesine ekler.
  Future<Sonuc<void>> mesajYildizla({
    required String sunucuMesajId,
    bool yildizla = true,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());
      if (yildizla) {
        await _istemci.from('starred_messages').upsert({
          'user_id': uid,
          'message_id': sunucuMesajId,
        });
      } else {
        await _istemci
            .from('starred_messages')
            .delete()
            .eq('user_id', uid)
            .eq('message_id', sunucuMesajId);
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının yıldızladığı mesajları oda bilgisiyle birlikte getirir.
  Future<Sonuc<List<Map<String, dynamic>>>> yildizliMesajlariGetir() async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());
      final yanit = await _istemci
          .from('starred_messages')
          .select('message_id, created_at, messages(id, room_id, content, type, created_at)')
          .eq('user_id', uid)
          .order('created_at', ascending: false)
          .limit(50);
      return Basarili(
        (yanit as List<dynamic>).cast<Map<String, dynamic>>(),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odadaki her kök mesajın kaç Alt Tartışma yanıtı olduğunu (`rootId -> adet`) döner.
  Future<Map<String, int>> altTartismaSayilariniGetir(String odaId) async {
    try {
      final yanit = await _istemci
          .from('messages')
          .select('thread_root_id')
          .eq('room_id', odaId)
          .not('thread_root_id', 'is', null)
          .isFilter('deleted_at', null);

      final sayim = <String, int>{};
      for (final s
          in (yanit as List<dynamic>).cast<Map<String, dynamic>>()) {
        final kokId = s['thread_root_id'] as String?;
        if (kokId != null) {
          sayim[kokId] = (sayim[kokId] ?? 0) + 1;
        }
      }
      return sayim;
    } on Object {
      return const {};
    }
  }

  /// Alt Tartışmaya anında yanıt gönderir (Outbox gecikmesi olmadan doğrudan sunucuya yazar).
  Future<Sonuc<MesajModeli>> altTartismaYanitiGonder({
    required String odaId,
    required String kokMesajId,
    required String icerik,
  }) async {
    final temiz = icerik.trim();
    if (temiz.isEmpty) {
      return const Basarisiz(DogrulamaHatasi('Boş yanıt gönderilemez.'));
    }
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final satir = await _istemci
          .from('messages')
          .insert({
            'client_message_id': _kimlikUretici.yeniKimlikUret(),
            'room_id': odaId,
            'sender_id': uid,
            'type': 'text',
            'content': temiz,
            'thread_root_id': kokMesajId,
          })
          .select()
          .single();

      return Basarili(sunucuSatirindanMesaj(satir));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Ham Supabase `messages` satırını [MesajModeli]'ne çevirir.
  MesajModeli sunucuSatirindanMesaj(Map<String, dynamic> s) {
    return MesajModeli(
      istemciMesajId: (s['client_message_id'] as String?) ?? (s['id'] as String),
      sunucuId: s['id'] as String,
      odaId: s['room_id'] as String,
      gonderenId: s['sender_id'] as String,
      tur: _metindenTure((s['type'] as String?) ?? 'text'),
      icerik: s['content'] as String?,
      yanitlananId: s['reply_to_id'] as String?,
      altTartismaKokId: s['thread_root_id'] as String?,
      efekt: _metindenEfekte((s['effect'] as String?) ?? 'none'),
      spoilerMi: (s['is_spoiler'] as bool?) ?? false,
      tekSeferlikMi: (s['is_view_once'] as bool?) ?? false,
      sessizMi: (s['is_silent'] as bool?) ?? false,
      sabitliMi: (s['is_pinned'] as bool?) ?? false,
      senkronDurumu: SenkronDurumu.senkronize,
      ustveri: (s['metadata'] as Map<String, dynamic>?) ?? const {},
      olusturulmaZamani: DateTime.parse(s['created_at'] as String),
      duzenlenmeZamani: s['edited_at'] != null
          ? DateTime.tryParse(s['edited_at'] as String)
          : null,
      silinmeZamani: s['deleted_at'] != null
          ? DateTime.tryParse(s['deleted_at'] as String)
          : null,
    );
  }

  /// Alt Tartışma (Thread) kök mesajını ve tüm yanıtlarını sunucudan getirir.
  Future<Sonuc<({MesajModeli? kok, List<MesajModeli> yanitlar})>>
      altTartismaMesajlariniGetir(String kokMesajId) async {
    try {
      final kokSatir = await _istemci
          .from('messages')
          .select()
          .eq('id', kokMesajId)
          .maybeSingle();

      final yanitSatirlar = await _istemci
          .from('messages')
          .select()
          .eq('thread_root_id', kokMesajId)
          .order('created_at', ascending: true)
          .limit(100);

      MesajModeli satirdanModele(Map<String, dynamic> s) {
        return MesajModeli(
          istemciMesajId: (s['client_message_id'] as String?) ?? (s['id'] as String),
          sunucuId: s['id'] as String,
          odaId: s['room_id'] as String,
          gonderenId: s['sender_id'] as String,
          tur: _metindenTure((s['type'] as String?) ?? 'text'),
          icerik: s['content'] as String?,
          yanitlananId: s['reply_to_id'] as String?,
          altTartismaKokId: s['thread_root_id'] as String?,
          efekt: _metindenEfekte((s['effect'] as String?) ?? 'none'),
          spoilerMi: (s['is_spoiler'] as bool?) ?? false,
          tekSeferlikMi: (s['is_view_once'] as bool?) ?? false,
          sessizMi: (s['is_silent'] as bool?) ?? false,
          sabitliMi: (s['is_pinned'] as bool?) ?? false,
          senkronDurumu: SenkronDurumu.senkronize,
          ustveri: (s['metadata'] as Map<String, dynamic>?) ?? const {},
          olusturulmaZamani: DateTime.parse(s['created_at'] as String),
          duzenlenmeZamani: s['edited_at'] != null
              ? DateTime.tryParse(s['edited_at'] as String)
              : null,
          silinmeZamani: s['deleted_at'] != null
              ? DateTime.tryParse(s['deleted_at'] as String)
              : null,
        );
      }

      final kok = kokSatir != null ? satirdanModele(kokSatir) : null;
      final yanitlar = (yanitSatirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(satirdanModele)
          .toList();
      return Basarili((kok: kok, yanitlar: yanitlar));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir odanın en güncel 20 mesajını sunucudan çekip yerel Drift'e yazar.
  Future<void> sonMesajlariYenile(String odaId) async {
    try {
      final yanit = await _istemci
          .from('messages')
          .select()
          .eq('room_id', odaId)
          .isFilter('scheduled_for', null)
          .isFilter('thread_root_id', null)
          .order('created_at', ascending: false)
          .limit(20);
      final satirlar = (yanit as List<dynamic>).cast<Map<String, dynamic>>();
      if (satirlar.isNotEmpty) {
        await _yerelVeritabani.mesajlariTopluKaydet(
          satirlar.map(_sunucudanYerele).toList(),
        );
      }
    } on Object {
      // Çevrimdışıysa yerel akış aynen korunur
    }
  }

  /// Mesajı okundu olarak işaretler (mavi tik + okuyanlar listesi).
  Future<Sonuc<void>> okunduIsaretle(String sunucuMesajId) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());
      final simdi = DateTime.now().toUtc().toIso8601String();

      await _istemci.from('message_receipts').upsert({
        'message_id': sunucuMesajId,
        'user_id': uid,
        'delivered_at': simdi,
        'read_at': simdi,
      });
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odadaki tüm gelen mesajları teslim alındı (`delivered_at` — gri çift tik)
  /// olarak işaretler.
  Future<void> odayiTeslimAldimIsaretle(String odaId) async {
    try {
      await _istemci.rpc<int>(
        'rpc_mark_messages_delivered',
        params: {'p_room_id': odaId},
      );
    } on Object catch (e) {
      UygulamaLoglayici.uyari(
        'Teslim işaretleme başarısız: $e',
        kaynak: 'SohbetDeposu',
      );
    }
  }

  /// Kullanıcı odayı açtığında okunmuş (`read_at` — mavi çift tik) bilgisini
  /// kullanıcının gizlilik ayarına göre sunucuya işler.
  Future<void> odayiOkudumIsaretle(String odaId) async {
    try {
      await _istemci.rpc<int>(
        'rpc_mark_room_read',
        params: {'p_room_id': odaId},
      );
    } on Object catch (e) {
      UygulamaLoglayici.uyari(
        'Okundu işaretleme başarısız: $e',
        kaynak: 'SohbetDeposu',
      );
    }
  }

  /// Gönderdiğim mesajların gerçek Tek / Gri Çift / Mavi Çift tik haritasını
  /// sunucudan (`rpc_get_room_receipt_summary`) çeker.
  Future<Map<String, MesajTikDurumu>> odaTikOzetiniGetir(String odaId) async {
    try {
      final yanit = await _istemci.rpc<List<dynamic>>(
        'rpc_get_room_receipt_summary',
        params: {'p_room_id': odaId},
      );
      final harita = <String, MesajTikDurumu>{};
      for (final s in yanit.cast<Map<String, dynamic>>()) {
        final mid = s['message_id'] as String?;
        if (mid == null) continue;
        final teslim = (s['delivered_count'] as num?)?.toInt() ?? 0;
        final okuma = (s['read_count'] as num?)?.toInt() ?? 0;
        final digerUye = (s['other_member_count'] as num?)?.toInt() ?? 1;

        harita[mid] = hesaplaOdaTikDurumu(
          teslimSayisi: teslim,
          okumaSayisi: okuma,
          digerUyeSayisi: digerUye,
        );
      }
      return harita;
    } on Object catch (e) {
      UygulamaLoglayici.uyari(
        'Tik özeti alınamadı: $e',
        kaynak: 'SohbetDeposu',
      );
      return const {};
    }
  }

  /// Gönderdiğim bir mesajın üye bazlı teslim ve okunma detaylarını döner.
  Future<List<MesajTikDetayi>> mesajTikDetayiniGetir(
    String sunucuMesajId,
  ) async {
    try {
      final yanit = await _istemci.rpc<List<dynamic>>(
        'rpc_get_message_receipt_details',
        params: {'p_message_id': sunucuMesajId},
      );
      return yanit.cast<Map<String, dynamic>>().map((s) {
        final iletildiHam = s['delivered_at'] as String?;
        final okunduHam = s['read_at'] as String?;
        return MesajTikDetayi(
          kullaniciId: s['user_id'] as String? ?? '',
          gorunenAd: s['display_name'] as String? ?? 'Üye',
          kullaniciAdi: s['username'] as String? ?? '',
          avatarUrl: s['avatar_url'] as String?,
          iletildiTarihi:
              iletildiHam != null ? DateTime.tryParse(iletildiHam) : null,
          okunduTarihi:
              okunduHam != null ? DateTime.tryParse(okunduHam) : null,
        );
      }).toList();
    } on Object {
      return const [];
    }
  }

  YerelMesajlarCompanion _sunucudanYerele(Map<String, dynamic> s) {
    return YerelMesajlarCompanion.insert(
      istemciMesajId: s['client_message_id'] as String,
      sunucuId: Value(s['id'] as String),
      odaId: s['room_id'] as String,
      gonderenId: s['sender_id'] as String,
      tur: Value((s['type'] as String?) ?? 'text'),
      icerik: Value(s['content'] as String?),
      yanitlananId: Value(s['reply_to_id'] as String?),
      altTartismaKokId: Value(s['thread_root_id'] as String?),
      efekt: Value((s['effect'] as String?) ?? 'none'),
      spoilerMi: Value((s['is_spoiler'] as bool?) ?? false),
      tekSeferlikMi: Value((s['is_view_once'] as bool?) ?? false),
      sessizMi: Value((s['is_silent'] as bool?) ?? false),
      sabitliMi: Value((s['is_pinned'] as bool?) ?? false),
      ustveriJson: Value(jsonEncode(s['metadata'] ?? const <String, dynamic>{})),
      senkronDurumu: const Value('synced'),
      duzenlenmeZamani: Value(
        s['edited_at'] != null ? DateTime.tryParse(s['edited_at'] as String) : null,
      ),
      silinmeZamani: Value(
        s['deleted_at'] != null ? DateTime.tryParse(s['deleted_at'] as String) : null,
      ),
      olusturulmaZamani: DateTime.parse(s['created_at'] as String),
    );
  }

  MesajModeli _yereldenMesaja(YerelMesajlarData d) {
    return MesajModeli(
      istemciMesajId: d.istemciMesajId,
      sunucuId: d.sunucuId,
      odaId: d.odaId,
      gonderenId: d.gonderenId,
      tur: _metindenTure(d.tur),
      icerik: d.icerik,
      yanitlananId: d.yanitlananId,
      altTartismaKokId: d.altTartismaKokId,
      efekt: _metindenEfekte(d.efekt),
      spoilerMi: d.spoilerMi,
      tekSeferlikMi: d.tekSeferlikMi,
      sessizMi: d.sessizMi,
      sabitliMi: d.sabitliMi,
      senkronDurumu: _metindenSenkrona(d.senkronDurumu),
      hataMesaji: d.hataMesaji,
      ustveri: (jsonDecode(d.ustveriJson) as Map<String, dynamic>?) ?? const {},
      olusturulmaZamani: d.olusturulmaZamani,
      duzenlenmeZamani: d.duzenlenmeZamani,
      silinmeZamani: d.silinmeZamani,
    );
  }

  /// Odada kullanıcının gönderdiği son mesajın sunucu kimliğini döner.
  Future<String?> sonGonderilenMesajIdGetir({
    required String odaId,
    required String gonderenId,
  }) async {
    try {
      final sonuc = await _istemci
          .from('messages')
          .select('id')
          .eq('room_id', odaId)
          .eq('sender_id', gonderenId)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();
      return sonuc?['id'] as String?;
    } on Object {
      return null;
    }
  }

  String _efekttenMetne(MesajEfekti e) => switch (e) {
        MesajEfekti.yok => 'none',
        MesajEfekti.konfeti => 'confetti',
        MesajEfekti.hediye => 'gift',
        MesajEfekti.fisilti => 'whisper',
        MesajEfekti.vurgu => 'shout',
      };

  MesajEfekti _metindenEfekte(String m) => switch (m) {
        'confetti' => MesajEfekti.konfeti,
        'gift' => MesajEfekti.hediye,
        'whisper' => MesajEfekti.fisilti,
        'shout' => MesajEfekti.vurgu,
        _ => MesajEfekti.yok,
      };

  MesajTuru _metindenTure(String m) => switch (m) {
        'media' => MesajTuru.medya,
        'voice' => MesajTuru.sesliMesaj,
        'video_note' => MesajTuru.goruntuluMesaj,
        'file' => MesajTuru.dosya,
        'poll' => MesajTuru.anket,
        'event' => MesajTuru.etkinlik,
        'doodle' => MesajTuru.cizim,
        'system' => MesajTuru.sistem,
        _ => MesajTuru.metin,
      };

  SenkronDurumu _metindenSenkrona(String m) => switch (m) {
        'uploading' => SenkronDurumu.yukleniyor,
        'synced' => SenkronDurumu.senkronize,
        'failed' => SenkronDurumu.hatali,
        _ => SenkronDurumu.bekliyor,
      };
}
