import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/rehber/rehber_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// M2 — Grup Odaları, DM, Davet Kodu, Roller, Kişi Etiketleri ve Gizlilikli
/// Kullanıcı Arama Deposu.
class SupabaseOdaDeposu implements OdaDeposu {
  /// [SupabaseOdaDeposu] oluşturur.
  SupabaseOdaDeposu({
    required SupabaseClient istemci,
    required UygulamaVeritabani yerelVeritabani,
    RehberServisi? rehberServisi,
  })  : _istemci = istemci,
        _yerelVeritabani = yerelVeritabani,
        _rehberServisi = rehberServisi;

  final SupabaseClient _istemci;
  final UygulamaVeritabani _yerelVeritabani;
  final RehberServisi? _rehberServisi;
  final _dmKarsiDenetleyici =
      StreamController<Map<String, String>>.broadcast();
  Map<String, String> _dmKarsiKullanicilar = const {};

  /// Birebir (DM) oda ID -> karşı taraf kullanıcı ID eşlemesi.
  Map<String, String> get dmKarsiKullanicilar => _dmKarsiKullanicilar;

  /// DM karşı taraf kullanıcı ID haritası güncellendikçe yayın yapar.
  Stream<Map<String, String>> get dmKarsiKullanicilarAkisi =>
      _dmKarsiDenetleyici.stream;

  @override
  Stream<List<OdaModeli>> odalariIzle({required bool arsivli}) {
    return _yerelVeritabani.odalariIzle(arsivli: arsivli).map(
          (satirlar) => satirlar.map(_yereldenOdaya).toList(),
        );
  }

  /// Kullanıcının üyesi olduğu tüm odaları sunucudan çekip yerel Drift'e yazar.
  Future<Sonuc<void>> odalariSunucudanSenkronizeEt() async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final satirlar = await _istemci
          .from('room_members')
          .select(
            'is_pinned, is_archived, media_visibility_override, last_read_at, joined_at, rooms(*)',
          )
          .eq('user_id', uid);

      final rawSatirlar =
          (satirlar as List<dynamic>).cast<Map<String, dynamic>>();

      final tumOdaIdleri = rawSatirlar
          .map((r) => (r['rooms'] as Map<String, dynamic>?)?['id'] as String?)
          .whereType<String>()
          .toList();

      // Her oda için son mesaj önizlemesi ve okunmamış mesaj sayısını tek sorguda hesapla
      final sonMesajlar = <String, String>{};
      final sonOkumaZamanlari = <String, DateTime>{};
      final okunmamislar = <String, int>{};
      for (final r in rawSatirlar) {
        final oda = r['rooms'] as Map<String, dynamic>?;
        if (oda == null) continue;
        final rid = oda['id'] as String;
        final okumaStr =
            (r['last_read_at'] as String?) ?? (r['joined_at'] as String?);
        if (okumaStr != null) {
          final parsed = DateTime.tryParse(okumaStr);
          if (parsed != null) sonOkumaZamanlari[rid] = parsed;
        }
      }

      if (tumOdaIdleri.isNotEmpty) {
        try {
          final mesajlar = await _istemci
              .from('messages')
              .select('room_id, sender_id, type, content, created_at')
              .inFilter('room_id', tumOdaIdleri)
              .isFilter('deleted_at', null)
              .order('created_at', ascending: false)
              .limit(300);

          for (final m
              in (mesajlar as List<dynamic>).cast<Map<String, dynamic>>()) {
            final rid = m['room_id'] as String;
            if (!sonMesajlar.containsKey(rid)) {
              final tur = (m['type'] as String?) ?? 'text';
              final icerik = (m['content'] as String?)?.trim() ?? '';
              sonMesajlar[rid] = switch (tur) {
                'audio' => 'Sesli mesaj',
                'video_note' => 'Dairesel video notu',
                'media' => icerik.isNotEmpty ? icerik : 'Fotoğraf',
                'file' => icerik.isNotEmpty ? 'Dosya: $icerik' : 'Dosya',
                'doodle' => 'Çizim',
                'poll' => icerik.isNotEmpty ? 'Anket: $icerik' : 'Anket',
                _ => icerik.isNotEmpty ? icerik : 'Yeni mesaj',
              };
            }
            final gonderen = m['sender_id'] as String?;
            final zaman =
                DateTime.tryParse((m['created_at'] as String?) ?? '');
            final sonOkuma = sonOkumaZamanlari[rid];
            if (gonderen != uid &&
                zaman != null &&
                (sonOkuma == null || zaman.isAfter(sonOkuma))) {
              okunmamislar[rid] = (okunmamislar[rid] ?? 0) + 1;
            }
          }
        } on Object {
          // Mesaj önizlemesi alınamazsa oda listesi senkronizasyonunu engelleme.
        }
      }

      await _rehberServisi?.rehberiYukle();

      // Birebir (DM) odaların karşı üye kimliğini, görünen adını ve avatarını
      // tek sorguda çekip eşleştiriyoruz.
      final dmOdaIdleri = rawSatirlar
          .map((r) => r['rooms'] as Map<String, dynamic>?)
          .where((o) => o != null && o['type'] == 'direct')
          .map((o) => o!['id'] as String)
          .toList();

      final dmAdlari = <String, String>{};
      final dmTelefonlari = <String, String?>{};
      final dmAvatarlari = <String, String?>{};
      final dmKarsiHaritasi = <String, String>{};
      if (dmOdaIdleri.isNotEmpty) {
        final digerUyeler = await _istemci
            .from('room_members')
            .select('room_id, user_id, profiles(display_name, username, avatar_url, phone_e164)')
            .inFilter('room_id', dmOdaIdleri)
            .neq('user_id', uid);
        for (final u
            in (digerUyeler as List<dynamic>).cast<Map<String, dynamic>>()) {
          final profil = (u['profiles'] as Map<String, dynamic>?) ?? const {};
          final telefon = profil['phone_e164'] as String?;
          final varsayilanAd = (profil['display_name'] as String?) ??
              (profil['username'] as String?);
          final rid = u['room_id'] as String;
          final karsiUid = u['user_id'] as String?;
          if (karsiUid != null && karsiUid.isNotEmpty) {
            dmKarsiHaritasi[rid] = karsiUid;
          }
          dmTelefonlari[rid] = telefon;
          final rehberAdi = _rehberServisi?.rehberAdiGetir(telefon);
          if (rehberAdi != null && rehberAdi.isNotEmpty) {
            dmAdlari[rid] = rehberAdi;
          } else if (varsayilanAd != null && varsayilanAd.isNotEmpty) {
            dmAdlari[rid] = varsayilanAd;
          }
          dmAvatarlari[rid] = profil['avatar_url'] as String?;
        }
      }
      _dmKarsiKullanicilar = Map<String, String>.unmodifiable(dmKarsiHaritasi);
      if (!_dmKarsiDenetleyici.isClosed) {
        _dmKarsiDenetleyici.add(_dmKarsiKullanicilar);
      }

      final eslenecekler = <YerelOdalarCompanion>[];
      for (final r in rawSatirlar) {
        final oda = r['rooms'] as Map<String, dynamic>?;
        if (oda == null) continue;
        final odaId = oda['id'] as String;
        final dmMi = oda['type'] == 'direct';
        final rehberAdi = dmMi
            ? _rehberServisi?.rehberAdiGetir(dmTelefonlari[odaId])
            : null;
        final cozulmusAd = rehberAdi ??
            (oda['name'] as String?) ??
            dmAdlari[odaId] ??
            'Birebir Sohbet';
        final cozulmusAvatar =
            (oda['avatar_url'] as String?) ?? dmAvatarlari[odaId];
        eslenecekler.add(
          YerelOdalarCompanion.insert(
            id: odaId,
            tur: oda['type'] as String,
            ad: Value(cozulmusAd),
            aciklama: Value((oda['description'] as String?) ?? ''),
            avatarYolu: Value(cozulmusAvatar),
            davetKodu: Value(oda['invite_code'] as String?),
            duyuruModuMu: Value((oda['is_announcement_only'] as bool?) ?? false),
            ortakArkaPlanUrl: Value(oda['wallpaper_url'] as String?),
            seriSayaci: Value((oda['streak_count'] as int?) ?? 0),
            xpPuani: Value((oda['xp_points'] as int?) ?? 0),
            seviye: Value((oda['level'] as int?) ?? 1),
            sabitliMi: Value((r['is_pinned'] as bool?) ?? false),
            arsivliMi: Value((r['is_archived'] as bool?) ?? false),
            medyaGorunurluguEzmesi:
                Value(r['media_visibility_override'] as bool?),
            okunmamisSayisi: Value(okunmamislar[odaId] ?? 0),
            sonMesajOnizleme: Value(sonMesajlar[odaId]),
            guncellenmeZamani:
                DateTime.tryParse((oda['updated_at'] as String?) ?? '') ??
                    DateTime.now(),
          ),
        );
      }

      await _yerelVeritabani.odalariKaydet(eslenecekler);
      await _yerelVeritabani.sunucudaOlmayanOdalariTemizle(
        eslenecekler.map((e) => e.id.value).toSet(),
      );
      // Cihaz senkronize olduğunda gelen mesajları teslim alındı (gri çift tik) işaretle
      for (final e in eslenecekler) {
        try {
          await _istemci.rpc<int>(
            'rpc_mark_messages_delivered',
            params: {'p_room_id': e.id.value},
          );
        } on Object {
          // Sessizce devam et.
        }
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının odayı açtığında okundu zaman damgasını (`last_read_at`)
  /// güncelleyerek sohbet listesindeki okunmamış sayacını sıfırlar.
  Future<void> odayiOkunduIsaretle(String odaId) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return;
      await _istemci
          .from('room_members')
          .update({'last_read_at': DateTime.now().toUtc().toIso8601String()})
          .eq('room_id', odaId)
          .eq('user_id', uid);
      await odalariSunucudanSenkronizeEt();
    } on Object {
      // Sessizce geç.
    }
  }

  @override
  Future<Sonuc<String>> grupOdasiOlustur({
    required String ad,
    String aciklama = '',
    List<String> ilkUyeKimlikleri = const [],
    bool herkeseAcikMi = false,
    String kategori = 'genel',
    bool katilimOnayiGerekliMi = false,
  }) async {
    if (ad.trim().isEmpty) {
      return const Basarisiz(DogrulamaHatasi('Oda adı boş olamaz.'));
    }

    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final davetKodu = _davetKoduUret();
      final yeniOda = await _istemci
          .from('rooms')
          .insert({
            'type': 'group',
            'name': ad.trim(),
            'description': aciklama.trim(),
            'invite_code': davetKodu,
            'is_public': herkeseAcikMi,
            'category': kategori.trim().isEmpty ? 'genel' : kategori.trim(),
            'require_join_approval': katilimOnayiGerekliMi,
            'created_by': uid,
          })
          .select('id')
          .single();

      final odaId = yeniOda['id'] as String;
      await _istemci.from('room_members').insert({
        'room_id': odaId,
        'user_id': uid,
        'role': 'owner',
      });

      // İlk seçilen üyeleri gizlilik politikasına saygılı RPC ile ekle / davet et.
      for (final uyeId in ilkUyeKimlikleri.where((id) => id != uid)) {
        try {
          await _istemci.rpc<String>(
            'rpc_add_or_invite_member',
            params: {'p_room_id': odaId, 'p_target_user_id': uyeId},
          );
        } on Object {
          // Gizliliği 'nobody' olan kullanıcı varsa oda oluşumunu engelleme.
        }
      }
      await odalariSunucudanSenkronizeEt();
      return Basarili(odaId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<String>> davetKoduylaKatil(String davetKodu) async {
    try {
      final yanit = await _istemci.rpc<String>(
        'rpc_join_room_by_invite_code',
        params: {'p_code': davetKodu.trim()},
      );
      if (yanit.startsWith('PENDING:')) {
        return const Basarisiz(
          DogrulamaHatasi(
            'Katılım isteğiniz gönderildi! Grup yöneticisi onayladığında odaya ekleneceksiniz.',
          ),
        );
      }
      await odalariSunucudanSenkronizeEt();
      return Basarili(yanit);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<String>> birebirSohbetBaslat(String hedefKullaniciId) async {
    try {
      final odaId = await _istemci.rpc<String>(
        'rpc_get_or_create_dm',
        params: {'p_target_user_id': hedefKullaniciId},
      );
      await odalariSunucudanSenkronizeEt();
      return Basarili(odaId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Algoritma 7: 4'ü 1 yerde gizlilik duyarlı kullanıcı araması:
  /// 1) `@username`
  /// 2) Uygulama profil adı (`display_name`)
  /// 3) Telefon numarası (`phone_e164`)
  /// 4) Telefon rehberinde kayıtlı ad (cihaz rehberinden numara çözüp arar)
  Future<Sonuc<List<KullaniciProfili>>> kullaniciAra(String sorgu) async {
    final temiz = sorgu.trim();
    if (temiz.length < 2) return const Basarili([]);
    try {
      await _rehberServisi?.rehberiYukle();
      final rehberNumaralari =
          _rehberServisi?.adaGoreTelefonlariBul(temiz) ?? const <String>[];

      final sorgular = <String>[
        temiz,
        for (final tel in rehberNumaralari)
          if (tel != temiz) tel,
      ];

      final yanitlar = await Future.wait(
        sorgular.map(
          (q) => _istemci.rpc<List<dynamic>>(
            'rpc_search_users_safe',
            params: {'p_query': q},
          ),
        ),
      );

      final gorulenIdler = <String>{};
      final liste = <KullaniciProfili>[];
      for (final yanit in yanitlar) {
        for (final s in yanit.cast<Map<String, dynamic>>()) {
          final id = s['id'] as String;
          if (!gorulenIdler.add(id)) continue;
          final telefon = s['phone_e164'] as String?;
          final varsayilanAd = s['display_name'] as String;
          liste.add(
            KullaniciProfili(
              id: id,
              kullaniciAdi: s['username'] as String,
              gorunenAd: _rehberServisi?.gorunenAdiCoz(
                    varsayilanAd: varsayilanAd,
                    telefon: telefon,
                  ) ??
                  varsayilanAd,
              avatarUrl: s['avatar_url'] as String?,
              telefonE164: telefon,
            ),
          );
        }
      }
      return Basarili(liste);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<void>> kisiEtiketiGuncelle({
    required String odaId,
    required String hedefKullaniciId,
    required String? etiketMetni,
    required String? etiketRenkHex,
  }) async {
    try {
      await _istemci
          .from('room_members')
          .update({
            'member_tag_text': etiketMetni?.trim(),
            'member_tag_color': etiketRenkHex,
          })
          .eq('room_id', odaId)
          .eq('user_id', hedefKullaniciId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Duyuru modu, süreli mesaj zamanlayıcısı veya paylaşımlı oda arka planını
  /// günceller (sadece owner/admin — RLS tarafından korunur).
  Future<Sonuc<void>> odaAyarlariniGuncelle({
    required String odaId,
    String? ad,
    String? aciklama,
    String? avatarUrl,
    bool? duyuruModuMu,
    bool? katilimOnayiGerekliMi,
    bool? altTartismaAcikMi,
    bool? herkeseAcikMi,
    String? kategori,
    int? sureliMesajSaniye,
    String? ortakArkaPlanUrl,
  }) async {
    try {
      await _istemci.from('rooms').update({
        if (ad != null && ad.trim().isNotEmpty) 'name': ad.trim(),
        if (aciklama != null) 'description': aciklama.trim(),
        if (avatarUrl != null) 'avatar_url': avatarUrl,
        if (duyuruModuMu != null) 'is_announcement_only': duyuruModuMu,
        if (katilimOnayiGerekliMi != null)
          'require_join_approval': katilimOnayiGerekliMi,
        if (altTartismaAcikMi != null) 'allow_threads': altTartismaAcikMi,
        if (herkeseAcikMi != null) 'is_public': herkeseAcikMi,
        if (kategori != null && kategori.trim().isNotEmpty)
          'category': kategori.trim(),
        if (sureliMesajSaniye != null)
          'disappearing_ttl_sec':
              sureliMesajSaniye <= 0 ? null : sureliMesajSaniye,
        if (ortakArkaPlanUrl != null)
          'wallpaper_url':
              ortakArkaPlanUrl.isEmpty ? null : ortakArkaPlanUrl,
      }).eq('id', odaId);
      await odalariSunucudanSenkronizeEt();
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odaya katılım onayı bekleyen istekleri getirir (yalnızca sahip/yönetici).
  Future<Sonuc<List<KatilimIstegiModeli>>> katilimIstekleriniGetir(
    String odaId,
  ) async {
    try {
      final satirlar = await _istemci
          .from('room_join_requests')
          .select('id, user_id, created_at, profiles(display_name, username)')
          .eq('room_id', odaId)
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      final istekler = (satirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((s) {
        final p = (s['profiles'] as Map<String, dynamic>?) ?? const {};
        return KatilimIstegiModeli(
          id: s['id'] as String,
          kullaniciId: s['user_id'] as String,
          gorunenAd: (p['display_name'] as String?) ?? 'Kullanıcı',
          kullaniciAdi: (p['username'] as String?) ?? '',
          olusturulmaZamani:
              DateTime.tryParse((s['created_at'] as String?) ?? '') ??
                  DateTime.now(),
        );
      }).toList();
      return Basarili(istekler);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bekleyen katılım isteğini atomik RPC ile onaylar veya reddeder.
  Future<Sonuc<void>> katilimIsteginiYanitla({
    required String istekId,
    required bool onayla,
  }) async {
    try {
      await _istemci.rpc<void>(
        'rpc_resolve_join_request',
        params: {'p_request_id': istekId, 'p_approve': onayla},
      );
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Grup davet kodunu yeniler (eski kod geçersiz olur — yalnızca sahip/yönetici).
  Future<Sonuc<String>> davetKodunuYenile(String odaId) async {
    try {
      final yeniKod = _davetKoduUret();
      await _istemci
          .from('rooms')
          .update({'invite_code': yeniKod})
          .eq('id', odaId);
      await odalariSunucudanSenkronizeEt();
      return Basarili(yeniKod);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir üyenin grup içi rolünü (`admin` / `member`) günceller (yalnızca sahip).
  Future<Sonuc<void>> uyeRolunuGuncelle({
    required String odaId,
    required String hedefKullaniciId,
    required OdaRolu yeniRol,
  }) async {
    try {
      final rolMetni = yeniRol == OdaRolu.yonetici ? 'admin' : 'member';
      await _istemci
          .from('room_members')
          .update({'role': rolMetni})
          .eq('room_id', odaId)
          .eq('user_id', hedefKullaniciId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir üyeyi gruptan çıkarır (sahip/yönetici) veya kullanıcının kendisinin
  /// gruptan ayrılmasını sağlar.
  Future<Sonuc<void>> uyeyiOdadanCikar({
    required String odaId,
    required String hedefKullaniciId,
  }) async {
    try {
      await _istemci
          .from('room_members')
          .delete()
          .eq('room_id', odaId)
          .eq('user_id', hedefKullaniciId);
      await odalariSunucudanSenkronizeEt();
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Grup odasından atomik olarak ayrılır (`rpc_leave_room`).
  ///
  /// Kurucu ayrılıyorsa [yeniSahipId] (veya en kıdemli yönetici/üye) yeni
  /// kurucu olur; odadaki son kişi ayrılıyorsa oda otomatik silinir.
  Future<Sonuc<String>> odadanAyril({
    required String odaId,
    String? yeniSahipId,
    bool sessizMi = false,
  }) async {
    try {
      final sonuc = await _istemci.rpc<String>(
        'rpc_leave_room',
        params: {
          'p_room_id': odaId,
          'p_new_owner_id': yeniSahipId,
          'p_silent': sessizMi,
        },
      );
      await _yerelVeritabani.odayiYereldenSil(odaId);
      return Basarili(sonuc);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Grup odasını kalıcı olarak siler (yalnızca sahip — RLS korumalı).
  Future<Sonuc<void>> grubuSil(String odaId) async {
    try {
      await _istemci.from('rooms').delete().eq('id', odaId);
      await _yerelVeritabani.odayiYereldenSil(odaId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının bir odayı sabitleme, arşivleme, sessize alma veya oda bazlı
  /// Medya Görünürlüğü ezme tercihini günceller.
  Future<Sonuc<void>> uyelikTercihleriniGuncelle({
    required String odaId,
    bool? sabitliMi,
    bool? arsivliMi,
    DateTime? sessizBitis,
    bool? medyaGorunurluguEzmesi,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      await _istemci
          .from('room_members')
          .update({
            if (sabitliMi != null) 'is_pinned': sabitliMi,
            if (arsivliMi != null) 'is_archived': arsivliMi,
            if (sessizBitis != null)
              'muted_until': sessizBitis.millisecondsSinceEpoch == 0
                  ? null
                  : sessizBitis.toUtc().toIso8601String(),
            if (medyaGorunurluguEzmesi != null)
              'media_visibility_override': medyaGorunurluguEzmesi,
          })
          .eq('room_id', odaId)
          .eq('user_id', uid);
      await odalariSunucudanSenkronizeEt();
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Belirtilen odanın canlı meta verisini (ad, davet kodu, seri, XP, seviye) getirir.
  Future<Sonuc<OdaModeli>> odaDetayiGetir(String odaId) async {
    try {
      final oda = await _istemci
          .from('rooms')
          .select()
          .eq('id', odaId)
          .single();
      final tur = switch (oda['type'] as String?) {
        'direct' => OdaTuru.birebir,
        'saved' => OdaTuru.kayitliMesajlar,
        _ => OdaTuru.grup,
      };
      String odaAdi = (oda['name'] as String?) ?? '';
      String? odaAvatar = oda['avatar_url'] as String?;
      bool arsivliMi = false;
      final uid = _istemci.auth.currentUser?.id;
      if (uid != null) {
        final uyelik = await _istemci
            .from('room_members')
            .select('is_archived')
            .eq('room_id', odaId)
            .eq('user_id', uid)
            .maybeSingle();
        arsivliMi = (uyelik?['is_archived'] as bool?) ?? false;
      }
      if (tur == OdaTuru.birebir) {
        if (uid != null) {
          final karsi = await _istemci
              .from('room_members')
              .select('profiles(display_name, username, avatar_url, phone_e164)')
              .eq('room_id', odaId)
              .neq('user_id', uid)
              .limit(1)
              .maybeSingle();
          final p = (karsi?['profiles'] as Map<String, dynamic>?) ?? const {};
          final telefon = p['phone_e164'] as String?;
          final rehberAdi = _rehberServisi?.rehberAdiGetir(telefon);
          if (rehberAdi != null && rehberAdi.isNotEmpty) {
            odaAdi = rehberAdi;
          } else if (odaAdi.isEmpty) {
            odaAdi = (p['display_name'] as String?) ??
                (p['username'] as String?) ??
                'Birebir Sohbet';
          }
          odaAvatar ??= p['avatar_url'] as String?;
        }
      }
      if (odaAdi.isEmpty) odaAdi = 'Sohbet Odası';

      return Basarili(
        OdaModeli(
          id: oda['id'] as String,
          tur: tur,
          ad: odaAdi,
          aciklama: (oda['description'] as String?) ?? '',
          avatarUrl: odaAvatar,
          davetKodu: oda['invite_code'] as String?,
          arsivliMi: arsivliMi,
          duyuruModuMu: (oda['is_announcement_only'] as bool?) ?? false,
          katilimOnayiGerekliMi:
              (oda['require_join_approval'] as bool?) ?? false,
          altTartismaAcikMi: (oda['allow_threads'] as bool?) ?? true,
          herkeseAcikMi: (oda['is_public'] as bool?) ?? false,
          kategori: (oda['category'] as String?) ?? 'genel',
          ortakArkaPlanUrl: oda['wallpaper_url'] as String?,
          seriSayaci: (oda['streak_count'] as int?) ?? 0,
          xpPuani: (oda['xp_points'] as int?) ?? 0,
          seviye: (oda['level'] as int?) ?? 1,
          guncellenmeZamani:
              DateTime.tryParse((oda['updated_at'] as String?) ?? '') ??
                  DateTime.now(),
        ),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odadaki üyeleri profil, rol ve kişi etiketiyle birlikte listeler.
  Future<Sonuc<List<OdaUyesiModeli>>> odaUyeleriniGetir(String odaId) async {
    try {
      final satirlar = await _istemci
          .from('room_members')
          .select(
            'user_id, role, member_tag_text, member_tag_color, '
            'profiles(display_name, username, avatar_url, bio, phone_e164)',
          )
          .eq('room_id', odaId);

      await _rehberServisi?.rehberiYukle();
      final uyeler = (satirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((s) {
        final profil = (s['profiles'] as Map<String, dynamic>?) ?? const {};
        final telefon = profil['phone_e164'] as String?;
        final varsayilanAd = (profil['display_name'] as String?) ??
            (profil['username'] as String?) ??
            'Üye';
        final rol = switch (s['role'] as String?) {
          'owner' => OdaRolu.sahip,
          'admin' => OdaRolu.yonetici,
          _ => OdaRolu.uye,
        };
        return OdaUyesiModeli(
          kullaniciId: s['user_id'] as String,
          gorunenAd: _rehberServisi?.gorunenAdiCoz(
                varsayilanAd: varsayilanAd,
                telefon: telefon,
              ) ??
              varsayilanAd,
          kullaniciAdi: (profil['username'] as String?) ?? '',
          avatarUrl: profil['avatar_url'] as String?,
          biyografi: (profil['bio'] as String?) ?? '',
          telefonE164: telefon,
          rol: rol,
          etiketMetni: s['member_tag_text'] as String?,
          etiketRenkHex: s['member_tag_color'] as String?,
        );
      }).toList();
      return Basarili(uyeler);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mevcut bir grup odasına kullanıcıyı gizlilik politikasına göre doğrudan
  /// ekler (`'added'`), davet gönderir (`'invited'`) veya zaten üye olduğunu
  /// (`'already_member'`) döner.
  Future<Sonuc<String>> odaUyesiEkle({
    required String odaId,
    required String hedefKullaniciId,
  }) async {
    try {
      final sonuc = await _istemci.rpc<String>(
        'rpc_add_or_invite_member',
        params: {
          'p_room_id': odaId,
          'p_target_user_id': hedefKullaniciId,
        },
      );
      return Basarili(sonuc);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının bekleyen gelen grup davetlerini getirir (`rpc_get_my_room_invitations`).
  Future<Sonuc<List<GrupDavetiModeli>>> gelenGrupDavetleriniGetir() async {
    try {
      final yanit = await _istemci.rpc<List<dynamic>>(
        'rpc_get_my_room_invitations',
      );
      final liste = yanit.cast<Map<String, dynamic>>().map((s) {
        return GrupDavetiModeli(
          davetId: s['invitation_id'] as String,
          odaId: s['room_id'] as String,
          odaAdi: (s['room_name'] as String?) ?? 'Grup',
          odaAvatarUrl: s['room_avatar_url'] as String?,
          davetEdenAd: (s['inviter_name'] as String?) ?? 'Yönetici',
          davetEdenKullaniciAdi: (s['inviter_username'] as String?) ?? '',
          olusturulmaZamani:
              DateTime.tryParse((s['created_at'] as String?) ?? '') ??
                  DateTime.now(),
        );
      }).toList();
      return Basarili(liste);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Gelen grup davetini kabul eder veya reddeder (`rpc_respond_room_invitation`).
  /// Kabul edilirse katılınan `room_id` döner.
  Future<Sonuc<String?>> grupDavetiniYanitla({
    required String davetId,
    required bool kabulEt,
  }) async {
    try {
      final odaId = await _istemci.rpc<String?>(
        'rpc_respond_room_invitation',
        params: {
          'p_invitation_id': davetId,
          'p_accept': kabulEt,
        },
      );
      if (kabulEt) {
        await odalariSunucudanSenkronizeEt();
      }
      return Basarili(odaId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının kurucu veya yönetici olduğu tüm odalardaki bekleyen katılım
  /// isteklerini tek listede getirir.
  Future<Sonuc<List<YonetilenIstekModeli>>> yonettigimOdaIstekleriniGetir() async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final yonetilenUyelikler = await _istemci
          .from('room_members')
          .select('room_id, rooms(name)')
          .eq('user_id', uid)
          .inFilter('role', ['owner', 'admin']);

      final odaAdlari = <String, String>{};
      for (final u in (yonetilenUyelikler as List<dynamic>)
          .cast<Map<String, dynamic>>()) {
        final rid = u['room_id'] as String;
        final oda = (u['rooms'] as Map<String, dynamic>?) ?? const {};
        odaAdlari[rid] = (oda['name'] as String?) ?? 'Grup';
      }

      if (odaAdlari.isEmpty) return const Basarili([]);

      final satirlar = await _istemci
          .from('room_join_requests')
          .select(
            'id, room_id, user_id, created_at, profiles(display_name, username)',
          )
          .inFilter('room_id', odaAdlari.keys.toList())
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      final istekler = (satirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((s) {
        final p = (s['profiles'] as Map<String, dynamic>?) ?? const {};
        final rid = s['room_id'] as String;
        return YonetilenIstekModeli(
          istekId: s['id'] as String,
          odaId: rid,
          odaAdi: odaAdlari[rid] ?? 'Grup',
          kullaniciId: s['user_id'] as String,
          gorunenAd: (p['display_name'] as String?) ?? 'Kullanıcı',
          kullaniciAdi: (p['username'] as String?) ?? '',
          olusturulmaZamani:
              DateTime.tryParse((s['created_at'] as String?) ?? '') ??
                  DateTime.now(),
        );
      }).toList();

      return Basarili(istekler);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Gelen davet + yönetilen oda katılım isteği toplam rozet sayısını döner.
  Future<int> bekleyenBildirimSayisiGetir() async {
    try {
      final davetler = await gelenGrupDavetleriniGetir();
      final istekler = await yonettigimOdaIstekleriniGetir();
      final davetSayisi = switch (davetler) {
        Basarili<List<GrupDavetiModeli>>(:final veri) => veri.length,
        _ => 0,
      };
      final istekSayisi = switch (istekler) {
        Basarili<List<YonetilenIstekModeli>>(:final veri) => veri.length,
        _ => 0,
      };
      return davetSayisi + istekSayisi;
    } on Object {
      return 0;
    }
  }

  /// Keşfet sekmesi için herkese açık (Public) odaları arar ve listeler.
  Future<Sonuc<List<PublicOdaOzetModeli>>> publicOdalariListele({
    String sorgu = '',
    String kategori = 'tumu',
  }) async {
    try {
      final yanit = await _istemci.rpc<List<dynamic>>(
        'rpc_list_public_rooms',
        params: {
          'p_query': sorgu.trim(),
          'p_category': kategori.trim().isEmpty ? 'tumu' : kategori.trim(),
        },
      );

      final odalar = yanit.cast<Map<String, dynamic>>().map((s) {
        return PublicOdaOzetModeli(
          id: s['id'] as String,
          ad: (s['name'] as String?) ?? 'Grup',
          aciklama: (s['description'] as String?) ?? '',
          avatarUrl: s['avatar_url'] as String?,
          kategori: (s['category'] as String?) ?? 'genel',
          katilimOnayiGerekliMi:
              (s['require_join_approval'] as bool?) ?? false,
          seriSayaci: (s['streak_count'] as int?) ?? 0,
          seviye: (s['level'] as int?) ?? 1,
          uyeSayisi: (s['member_count'] as num?)?.toInt() ?? 0,
          uyeMi: (s['is_member'] as bool?) ?? false,
          bekleyenIstegiVarMi: (s['has_pending_request'] as bool?) ?? false,
        );
      }).toList();
      return Basarili(odalar);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Herkese açık bir odaya katılır veya onay gerekiyorsa istek gönderir.
  /// Dönen değer `'PENDING:<odaId>'` veya doğrudan `<odaId>` olur.
  Future<Sonuc<String>> publicOdayaKatil(String odaId) async {
    try {
      final yanit = await _istemci.rpc<String>(
        'rpc_join_public_room',
        params: {'p_room_id': odaId},
      );
      if (!yanit.startsWith('PENDING:')) {
        await odalariSunucudanSenkronizeEt();
      }
      return Basarili(yanit);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odanın kazandığı rozetleri (`room_badges`) listeler.
  Future<Sonuc<List<OdaRozetiModeli>>> odaRozetleriniGetir(String odaId) async {
    try {
      final satirlar = await _istemci
          .from('room_badges')
          .select('badge_code, earned_at')
          .eq('room_id', odaId)
          .order('earned_at', ascending: false);

      final rozetler = (satirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(
            (s) => OdaRozetiModeli(
              kod: s['badge_code'] as String,
              kazanilmaZamani:
                  DateTime.tryParse((s['earned_at'] as String?) ?? '') ??
                      DateTime.now(),
            ),
          )
          .toList();
      return Basarili(rozetler);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  String _davetKoduUret() {
    const harfler = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    String parca() =>
        List.generate(4, (_) => harfler[r.nextInt(harfler.length)]).join();
    return '${parca()}-${parca()}';
  }

  OdaModeli _yereldenOdaya(YerelOdalarData d) {
    final tur = switch (d.tur) {
      'direct' => OdaTuru.birebir,
      'saved' => OdaTuru.kayitliMesajlar,
      _ => OdaTuru.grup,
    };
    return OdaModeli(
      id: d.id,
      tur: tur,
      ad: d.ad ?? 'Sohbet',
      aciklama: d.aciklama,
      avatarUrl: d.avatarYolu,
      davetKodu: d.davetKodu,
      duyuruModuMu: d.duyuruModuMu,
      ortakArkaPlanUrl: d.ortakArkaPlanUrl,
      seriSayaci: d.seriSayaci,
      xpPuani: d.xpPuani,
      seviye: d.seviye,
      sabitliMi: d.sabitliMi,
      arsivliMi: d.arsivliMi,
      okunmamisSayisi: d.okunmamisSayisi,
      sonMesajOnizleme: d.sonMesajOnizleme,
      guncellenmeZamani: d.guncellenmeZamani,
    );
  }
}
