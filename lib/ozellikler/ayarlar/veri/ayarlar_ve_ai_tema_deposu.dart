import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Kullanıcının AI Tema Stüdyosu günlük kota bilgisi.
class AiTemaKotaBilgisi {
  /// [AiTemaKotaBilgisi] oluşturur.
  const AiTemaKotaBilgisi({
    required this.kalanHak,
    this.sifirlamaZamani,
  });

  final int kalanHak;
  final DateTime? sifirlamaZamani;
}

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

  /// Kullanıcının kalan günlük AI/Web tema hakkını ve sıfırlanma saatini döner.
  Future<AiTemaKotaBilgisi> aiTemaKotaBilgisiGetir() async {
    final uid = _istemci.auth.currentUser?.id;
    if (uid == null) return const AiTemaKotaBilgisi(kalanHak: 5);
    try {
      final nowUtc = DateTime.now().toUtc();
      final today = nowUtc.toIso8601String().substring(0, 10);
      final satir = await _istemci
          .from('user_preferences')
          .select('ai_theme_daily_count, ai_theme_reset_date')
          .eq('user_id', uid)
          .maybeSingle();
      final kullanilan = satir?['ai_theme_reset_date'] == today
          ? ((satir?['ai_theme_daily_count'] as num?)?.toInt() ?? 0)
          : 0;
      final kalan = (5 - kullanilan).clamp(0, 5);
      final sifirlama = kalan == 0
          ? DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day + 1)
          : null;
      return AiTemaKotaBilgisi(kalanHak: kalan, sifirlamaZamani: sifirlama);
    } on Object {
      return const AiTemaKotaBilgisi(kalanHak: 5);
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
        final resetIso = yanit.data is Map
            ? (yanit.data as Map)['next_reset_at'] as String?
            : null;
        return Basarisiz(KotaAsimHatasi(resetIso ?? ''));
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
        final resetIso =
            detay is Map ? detay['next_reset_at'] as String? : null;
        return Basarisiz(KotaAsimHatasi(resetIso ?? ''));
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
