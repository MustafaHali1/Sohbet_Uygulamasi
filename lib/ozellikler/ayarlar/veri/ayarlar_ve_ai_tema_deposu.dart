import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// M8 — 5 Kategorili Ayarlar Merkezi (`user_preferences`) ve AI Tema Stüdyosu
/// (`generate-ai-theme` Edge Function) Deposu.
class AyarlarVeAiTemaDeposu {
  /// [AyarlarVeAiTemaDeposu] oluşturur.
  const AyarlarVeAiTemaDeposu(this._istemci);

  final SupabaseClient _istemci;

  /// Kullanıcının tüm 5 kategorili ayarlarını buluttan getirir.
  Future<Sonuc<Map<String, dynamic>>> tercihleriGetir() async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final satir = await _istemci
          .from('user_preferences')
          .select()
          .eq('user_id', uid)
          .single();
      return Basarili(satir);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Belirli bir ayar kategorisini (`theme_config`, `privacy_settings`,
  /// `media_settings`, `notification_settings`) günceller.
  Future<Sonuc<void>> kategoriGuncelle({
    required String sutunAdi,
    required Map<String, dynamic> yeniDeger,
  }) async {
    const izinliSutunlar = {
      'theme_config',
      'privacy_settings',
      'media_settings',
      'notification_settings',
    };
    if (!izinliSutunlar.contains(sutunAdi)) {
      return const Basarisiz(DogrulamaHatasi('Geçersiz ayar kategorisi.'));
    }

    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      await _istemci.from('user_preferences').update({
        sutunAdi: yeniDeger,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('user_id', uid);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// AI Tema Stüdyosu Edge Function'ını (`generate-ai-theme`) çağırır.
  ///
  /// Kural 7: Gemini API anahtarı istemcide bulunmaz; bu metot yalnızca JWT
  /// ile sunucudaki Edge Function'ı tetikler ve dönen JSON'ı [TemaDenetleyici]
  /// içindeki `KontrastKoruyucu`ya iletilmek üzere döndürür.
  Future<Sonuc<Map<String, dynamic>>> aiTemaUret(
    String temaIstegi, {
    String kaynakModu = 'auto',
  }) async {
    final temiz = temaIstegi.trim();
    if (temiz.length < 2 || temiz.length > 120) {
      return const Basarisiz(
        DogrulamaHatasi('Tema isteği 2 ile 120 karakter arasında olmalıdır.'),
      );
    }

    try {
      final yanit = await _istemci.functions.invoke(
        'generate-ai-theme',
        body: {'prompt': temiz, 'source_mode': kaynakModu},
      );

      if (yanit.status == 429) {
        return const Basarisiz(
          KotaAsimHatasi('Günlük AI tema üretim limitine (5/5) ulaştınız.'),
        );
      }
      if (yanit.status != 200 || yanit.data is! Map<String, dynamic>) {
        final sunucuMesaji = yanit.data is Map
            ? (yanit.data as Map)['error'] as String?
            : null;
        return Basarisiz(
          BilinmeyenHata(
            sunucuMesaji ?? 'AI tema üretilemedi. Lütfen tekrar deneyin.',
          ),
        );
      }

      return Basarili(yanit.data as Map<String, dynamic>);
    } on FunctionException catch (e) {
      final detay = e.details;
      final sunucuMesaji =
          detay is Map ? detay['error'] as String? : null;
      if (e.status == 429) {
        return Basarisiz(
          KotaAsimHatasi(
            sunucuMesaji ?? 'Günlük AI tema üretim limitine (5/5) ulaştınız.',
          ),
        );
      }
      return Basarisiz(
        DogrulamaHatasi(
          sunucuMesaji ?? 'AI tema üretilemedi. Lütfen tekrar deneyin.',
        ),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }
}
