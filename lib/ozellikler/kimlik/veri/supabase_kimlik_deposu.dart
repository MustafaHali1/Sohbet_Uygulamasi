import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// M1 — Supabase tabanlı Kimlik Doğrulama, Profil ve Engelleme Deposu.
///
/// Kural 10: [guvenliCikisYap] çağrıldığında cihazın FCM token'ı sunucudan
/// silinir, Drift yerel tabloları ve [GuvenliDepo] tamamen temizlenir.
class SupabaseKimlikDeposu implements KimlikDeposu {
  /// [SupabaseKimlikDeposu] oluşturur.
  SupabaseKimlikDeposu({
    required SupabaseClient istemci,
    required UygulamaVeritabani yerelVeritabani,
    required GuvenliDepo guvenliDepo,
    Future<void> Function()? fcmTokenTemizleyici,
  })  : _istemci = istemci,
        _yerelVeritabani = yerelVeritabani,
        _guvenliDepo = guvenliDepo,
        _fcmTokenTemizleyici = fcmTokenTemizleyici;

  final SupabaseClient _istemci;
  final UygulamaVeritabani _yerelVeritabani;
  final GuvenliDepo _guvenliDepo;
  final Future<void> Function()? _fcmTokenTemizleyici;

  @override
  Future<Sonuc<KullaniciProfili?>> aktifKullaniciyiGetir() async {
    try {
      final oturumKullanicisi = _istemci.auth.currentUser;
      if (oturumKullanicisi == null) return const Basarili(null);

      final satir = await _istemci
          .from('profiles')
          .select()
          .eq('id', oturumKullanicisi.id)
          .maybeSingle();

      if (satir == null) return const Basarili(null);
      return Basarili(_satirdanProfile(satir));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<KullaniciProfili>> girisYap({
    required String eposta,
    required String parola,
  }) async {
    try {
      final yanit = await _istemci.auth
          .signInWithPassword(
            email: eposta.trim(),
            password: parola,
          )
          .timeout(const Duration(seconds: 20));
      final kullanici = yanit.user;
      if (kullanici == null) {
        return const Basarisiz(KimlikHatasi('Giriş yanıtı alınamadı.'));
      }

      final satir = await _istemci
          .from('profiles')
          .select()
          .eq('id', kullanici.id)
          .single()
          .timeout(const Duration(seconds: 15));
      return Basarili(_satirdanProfile(satir));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<KullaniciProfili>> kayitOl({
    required String eposta,
    required String parola,
    required String kullaniciAdi,
    required String gorunenAd,
    String? telefonE164,
  }) async {
    final temizKullaniciAdi = kullaniciAdi.trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9_]{3,24}$').hasMatch(temizKullaniciAdi)) {
      return const Basarisiz(
        DogrulamaHatasi(
          'Kullanıcı adı 3-24 karakter olmalı; yalnızca küçük harf, rakam ve alt çizgi içerebilir.',
        ),
      );
    }
    if (parola.length < 8) {
      return const Basarisiz(
        DogrulamaHatasi('Parola en az 8 karakter olmalıdır.'),
      );
    }

    try {
      final yanit = await _istemci.auth
          .signUp(
            email: eposta.trim(),
            password: parola,
            data: {
              'username': temizKullaniciAdi,
              'display_name': gorunenAd.trim(),
              if (telefonE164 != null && telefonE164.trim().isNotEmpty)
                'phone_e164': telefonE164.trim(),
            },
          )
          .timeout(const Duration(seconds: 20));

      final kullanici = yanit.user;
      if (kullanici == null) {
        return const Basarisiz(KimlikHatasi('Kayıt oluşturulamadı.'));
      }

      // Supabase'de E-posta Doğrulaması (Confirm Email) açıksa oturum hemen
      // dönmez; kullanıcıya net bilgi gösterilir.
      if (yanit.session == null) {
        return const Basarisiz(
          DogrulamaHatasi(
            'Hesabınız oluşturuldu! Devam etmek için e-posta kutunuzdaki '
            'doğrulama bağlantısına tıklayıp ardından Giriş Yap sekmesinden '
            'giriş yapın.',
          ),
        );
      }

      return Basarili(
        KullaniciProfili(
          id: kullanici.id,
          kullaniciAdi: temizKullaniciAdi,
          gorunenAd: gorunenAd.trim(),
          telefonE164: telefonE164?.trim(),
        ),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<void>> sifreSifirlamaGonder(String eposta) async {
    try {
      await _istemci.auth.resetPasswordForEmail(eposta.trim());
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Kullanıcının görünen ad, biyografi, telefon veya avatarını günceller.
  Future<Sonuc<KullaniciProfili>> profilGuncelle({
    String? gorunenAd,
    String? biyografi,
    String? telefonE164,
    String? avatarUrl,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final guncelleme = <String, dynamic>{
        'updated_at': DateTime.now().toUtc().toIso8601String(),
        if (gorunenAd != null) 'display_name': gorunenAd.trim(),
        if (biyografi != null) 'bio': biyografi.trim(),
        if (telefonE164 != null)
          'phone_e164': telefonE164.trim().isEmpty ? null : telefonE164.trim(),
        if (avatarUrl != null) 'avatar_url': avatarUrl,
      };

      final satir = await _istemci
          .from('profiles')
          .update(guncelleme)
          .eq('id', uid)
          .select()
          .single();
      return Basarili(_satirdanProfile(satir));
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Genel süreli kullanıcı durumunu (`Müsait`, `Çalışıyor` vb.) günceller.
  Future<Sonuc<void>> sureliDurumGuncelle({
    required String? durumMetni,
    Duration? sure,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final bitis = (durumMetni != null && sure != null)
          ? DateTime.now().toUtc().add(sure).toIso8601String()
          : null;

      await _istemci.from('profiles').update({
        'status_text': durumMetni?.trim(),
        'status_expires_at': bitis,
      }).eq('id', uid);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir kullanıcıyı engeller veya engelini kaldırır.
  Future<Sonuc<void>> engellemeDurumunuAyarla({
    required String hedefKullaniciId,
    required bool engelle,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      if (engelle) {
        await _istemci.from('blocked_users').upsert({
          'blocker_id': uid,
          'blocked_id': hedefKullaniciId,
        });
      } else {
        await _istemci
            .from('blocked_users')
            .delete()
            .eq('blocker_id', uid)
            .eq('blocked_id', hedefKullaniciId);
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Mevcut kullanıcının engellediği kullanıcıların profillerini döndürür.
  Future<Sonuc<List<KullaniciProfili>>> engellenenKullanicilariGetir() async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final engeller = await _istemci
          .from('blocked_users')
          .select('blocked_id, created_at')
          .eq('blocker_id', uid)
          .order('created_at', ascending: false);

      final idListesi = (engeller as List<dynamic>)
          .map((e) => (e as Map<String, dynamic>)['blocked_id'] as String)
          .toList();
      if (idListesi.isEmpty) return const Basarili([]);

      final profiller = await _istemci
          .from('profiles')
          .select()
          .inFilter('id', idListesi);

      final profilHaritasi = <String, KullaniciProfili>{};
      for (final p in profiller as List<dynamic>) {
        final profil = _satirdanProfile(p as Map<String, dynamic>);
        profilHaritasi[profil.id] = profil;
      }

      final sirali = <KullaniciProfili>[
        for (final id in idListesi)
          if (profilHaritasi[id] != null) profilHaritasi[id]!,
      ];
      return Basarili(sirali);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Belirtilen kullanıcının mevcut kullanıcı tarafından engellenip engellenmediğini döndürür.
  Future<Sonuc<bool>> kullaniciEngelliMi(String hedefKullaniciId) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final satir = await _istemci
          .from('blocked_users')
          .select('blocked_id')
          .eq('blocker_id', uid)
          .eq('blocked_id', hedefKullaniciId)
          .maybeSingle();
      return Basarili(satir != null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  @override
  Future<Sonuc<void>> guvenliCikisYap() async {
    try {
      if (_fcmTokenTemizleyici != null) {
        await _fcmTokenTemizleyici();
      }
      await _yerelVeritabani.tumKullaniciTablolariniTemizle();
      await _guvenliDepo.tumunuTemizle();
      await _istemci.auth.signOut();
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  KullaniciProfili _satirdanProfile(Map<String, dynamic> s) {
    return KullaniciProfili(
      id: s['id'] as String,
      kullaniciAdi: s['username'] as String,
      gorunenAd: s['display_name'] as String,
      telefonE164: s['phone_e164'] as String?,
      avatarUrl: s['avatar_url'] as String?,
      biyografi: (s['bio'] as String?) ?? '',
      durumMetni: s['status_text'] as String?,
      durumBitisZamani: s['status_expires_at'] != null
          ? DateTime.tryParse(s['status_expires_at'] as String)
          : null,
      sonGorulme: s['last_seen_at'] != null
          ? DateTime.tryParse(s['last_seen_at'] as String)
          : null,
    );
  }
}
