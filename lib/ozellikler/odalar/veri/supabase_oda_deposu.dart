import 'dart:math';

import 'package:drift/drift.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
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
  })  : _istemci = istemci,
        _yerelVeritabani = yerelVeritabani;

  final SupabaseClient _istemci;
  final UygulamaVeritabani _yerelVeritabani;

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
            'is_pinned, is_archived, media_visibility_override, rooms(*)',
          )
          .eq('user_id', uid);

      final rawSatirlar =
          (satirlar as List<dynamic>).cast<Map<String, dynamic>>();

      // Birebir (DM) odaların adı sunucuda NULL olduğundan karşı üyenin
      // gerçek görünen adını çekip eşleştiriyoruz.
      final dmOdaIdleri = rawSatirlar
          .map((r) => r['rooms'] as Map<String, dynamic>?)
          .where((o) => o != null && o['type'] == 'direct' && o['name'] == null)
          .map((o) => o!['id'] as String)
          .toList();

      final dmAdlari = <String, String>{};
      final dmAvatarlari = <String, String?>{};
      if (dmOdaIdleri.isNotEmpty) {
        final digerUyeler = await _istemci
            .from('room_members')
            .select('room_id, user_id, profiles(display_name, username, avatar_url)')
            .inFilter('room_id', dmOdaIdleri)
            .neq('user_id', uid);
        for (final u
            in (digerUyeler as List<dynamic>).cast<Map<String, dynamic>>()) {
          final profil = (u['profiles'] as Map<String, dynamic>?) ?? const {};
          final ad = (profil['display_name'] as String?) ??
              (profil['username'] as String?);
          final rid = u['room_id'] as String;
          if (ad != null && ad.isNotEmpty) {
            dmAdlari[rid] = ad;
          }
          dmAvatarlari[rid] = profil['avatar_url'] as String?;
        }
      }

      final eslenecekler = <YerelOdalarCompanion>[];
      for (final r in rawSatirlar) {
        final oda = r['rooms'] as Map<String, dynamic>?;
        if (oda == null) continue;
        final odaId = oda['id'] as String;
        final cozulmusAd =
            (oda['name'] as String?) ?? dmAdlari[odaId] ?? 'Birebir Sohbet';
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
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<String>> grupOdasiOlustur({
    required String ad,
    String aciklama = '',
    List<String> ilkUyeKimlikleri = const [],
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
            'created_by': uid,
          })
          .select('id')
          .single();

      final odaId = yeniOda['id'] as String;
      final uyeler = <Map<String, dynamic>>[
        {'room_id': odaId, 'user_id': uid, 'role': 'owner'},
        for (final uyeId in ilkUyeKimlikleri.where((id) => id != uid))
          {'room_id': odaId, 'user_id': uyeId, 'role': 'member'},
      ];
      await _istemci.from('room_members').insert(uyeler);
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

  /// Algoritma 7: `@username`, ad veya telefon numarasıyla gizlilik duyarlı
  /// kullanıcı araması (`rpc_search_users_safe`).
  Future<Sonuc<List<KullaniciProfili>>> kullaniciAra(String sorgu) async {
    if (sorgu.trim().length < 2) return const Basarili([]);
    try {
      final yanit = await _istemci.rpc<List<dynamic>>(
        'rpc_search_users_safe',
        params: {'p_query': sorgu.trim()},
      );
      final liste = yanit.cast<Map<String, dynamic>>().map((s) {
        return KullaniciProfili(
          id: s['id'] as String,
          kullaniciAdi: s['username'] as String,
          gorunenAd: s['display_name'] as String,
          avatarUrl: s['avatar_url'] as String?,
          telefonE164: s['phone_e164'] as String?,
        );
      }).toList();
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
              'muted_until': sessizBitis.toUtc().toIso8601String(),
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
      if (tur == OdaTuru.birebir && (odaAdi.isEmpty || odaAvatar == null)) {
        final uid = _istemci.auth.currentUser?.id;
        if (uid != null) {
          final karsi = await _istemci
              .from('room_members')
              .select('profiles(display_name, username, avatar_url)')
              .eq('room_id', odaId)
              .neq('user_id', uid)
              .limit(1)
              .maybeSingle();
          final p = (karsi?['profiles'] as Map<String, dynamic>?) ?? const {};
          if (odaAdi.isEmpty) {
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
          duyuruModuMu: (oda['is_announcement_only'] as bool?) ?? false,
          katilimOnayiGerekliMi:
              (oda['require_join_approval'] as bool?) ?? false,
          altTartismaAcikMi: (oda['allow_threads'] as bool?) ?? true,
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

      final uyeler = (satirlar as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((s) {
        final profil = (s['profiles'] as Map<String, dynamic>?) ?? const {};
        final rol = switch (s['role'] as String?) {
          'owner' => OdaRolu.sahip,
          'admin' => OdaRolu.yonetici,
          _ => OdaRolu.uye,
        };
        return OdaUyesiModeli(
          kullaniciId: s['user_id'] as String,
          gorunenAd: (profil['display_name'] as String?) ??
              (profil['username'] as String?) ??
              'Üye',
          kullaniciAdi: (profil['username'] as String?) ?? '',
          avatarUrl: profil['avatar_url'] as String?,
          biyografi: (profil['bio'] as String?) ?? '',
          telefonE164: profil['phone_e164'] as String?,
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

  /// Mevcut bir grup odasına kayıtlı bir kullanıcıyı doğrudan üye olarak ekler.
  Future<Sonuc<void>> odaUyesiEkle({
    required String odaId,
    required String hedefKullaniciId,
  }) async {
    try {
      await _istemci.from('room_members').upsert({
        'room_id': odaId,
        'user_id': hedefKullaniciId,
        'role': 'member',
      });
      return const Basarili(null);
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
