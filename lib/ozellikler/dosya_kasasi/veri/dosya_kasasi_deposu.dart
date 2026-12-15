import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Evrensel serbest `#etiket` listesini temizler, küçük harfe çeker, `#` ön
/// ekini standartlaştırır ve en fazla 5 etiketle sınırlar.
abstract final class EtiketNormalizatoru {
  /// Verilen ham etiket listesini güvenli ve tekil biçime dönüştürür.
  static Sonuc<List<String>> hazirla(List<String> hamEtiketler) {
    final temizler = <String>{};
    for (final raw in hamEtiketler) {
      final kirpilmis = raw.trim().replaceAll(RegExp(r'^#+'), '').trim();
      if (kirpilmis.isEmpty) continue;
      if (kirpilmis.length > 24) {
        return const Basarisiz(
          DogrulamaHatasi('Her etiket en fazla 24 karakter olabilir.'),
        );
      }
      temizler.add('#${kirpilmis.toLowerCase()}');
    }

    if (temizler.length > 5) {
      return const Basarisiz(
        DogrulamaHatasi('Bir dosyaya en fazla 5 adet #etiket eklenebilir.'),
      );
    }
    return Basarili(temizler.toList());
  }
}

/// Dosya Kasasındaki tek bir dosya kaydı.
class KasaDosyaKaydi {
  /// [KasaDosyaKaydi] oluşturur.
  const KasaDosyaKaydi({
    required this.id,
    required this.mesajId,
    required this.odaId,
    required this.yukleyenId,
    required this.dosyaAdi,
    required this.mimeTipi,
    required this.boyutBayt,
    required this.depolamaYolu,
    this.depolamaKovasi = 'chat-media',
    required this.etiketler,
    required this.yildizliMi,
    required this.olusturulmaZamani,
  });

  final String id;
  final String mesajId;
  final String odaId;
  final String yukleyenId;
  final String dosyaAdi;
  final String mimeTipi;
  final int boyutBayt;
  final String depolamaYolu;
  final String depolamaKovasi;
  final List<String> etiketler;
  final bool yildizliMi;
  final DateTime olusturulmaZamani;
}

/// M6 — Evrensel Serbest `#Etiketli` ve Yıldızlı Oda Dosya Kasası Deposu.
class DosyaKasasiDeposu {
  /// [DosyaKasasiDeposu] oluşturur.
  const DosyaKasasiDeposu(this._istemci);

  final SupabaseClient _istemci;

  /// Bir odadaki dosyaları opsiyonel serbest `#etiket` veya yıldız filtresiyle
  /// getirir (GIN indeksli `contains`).
  Future<Sonuc<List<KasaDosyaKaydi>>> odaDosyalariniGetir({
    required String odaId,
    String? etiketFiltresi,
    bool sadeceYildizlilar = false,
  }) async {
    try {
      var sorgu = _istemci
          .from('message_attachments')
          .select()
          .eq('room_id', odaId);

      if (sadeceYildizlilar) {
        sorgu = sorgu.eq('is_vault_starred', true);
      }
      if (etiketFiltresi != null && etiketFiltresi.trim().isNotEmpty) {
        final etiket = etiketFiltresi.trim().startsWith('#')
            ? etiketFiltresi.trim().toLowerCase()
            : '#${etiketFiltresi.trim().toLowerCase()}';
        sorgu = sorgu.contains('tags', [etiket]);
      }

      final yanit = await sorgu.order('created_at', ascending: false).limit(60);
      final kayitlar = (yanit as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map(_satirdanKayda)
          .toList();
      return Basarili(kayitlar);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Yüklenen bir dosyayı Dosya Kasası (`message_attachments`) tablosuna kaydeder.
  Future<Sonuc<void>> ekKaydet({
    required String mesajId,
    required String odaId,
    required String depolamaYolu,
    required String dosyaAdi,
    required String mimeTipi,
    required int boyutBayt,
    String depolamaKovasi = 'chat-media',
    List<String> etiketler = const [],
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      await _istemci.from('message_attachments').insert({
        'message_id': mesajId,
        'room_id': odaId,
        'uploader_id': uid,
        'storage_bucket': depolamaKovasi,
        'storage_path': depolamaYolu,
        'file_name': dosyaAdi,
        'mime_type': mimeTipi,
        'file_size_bytes': boyutBayt <= 0 ? 1 : boyutBayt,
        'tags': etiketler,
      });
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Private Storage'daki dosya için 1 saat geçerli imzalı indirme/açma URL'si üretir.
  Future<Sonuc<String>> imzaliUrlUret(String depolamaYolu) async {
    try {
      final url = await _istemci.storage
          .from('chat-media')
          .createSignedUrl(depolamaYolu, 3600);
      return Basarili(url);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Dosyanın serbest `#etiket` listesini günceller (en fazla 5 etiket).
  Future<Sonuc<List<String>>> dosyaEtiketleriniGuncelle({
    required String ekId,
    required List<String> yeniEtiketler,
  }) async {
    final hazir = EtiketNormalizatoru.hazirla(yeniEtiketler);
    if (hazir case Basarisiz<List<String>>(:final hata)) {
      return Basarisiz(hata);
    }
    final liste = (hazir as Basarili<List<String>>).veri;

    try {
      await _istemci
          .from('message_attachments')
          .update({'tags': liste})
          .eq('id', ekId);
      return Basarili(liste);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Dosyayı Dosya Kasasında öne çıkarır (yıldızlar) veya yıldızını kaldırır.
  Future<Sonuc<void>> yildizDurumunuGuncelle({
    required String ekId,
    required bool yildizliMi,
  }) async {
    try {
      await _istemci
          .from('message_attachments')
          .update({'is_vault_starred': yildizliMi})
          .eq('id', ekId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  KasaDosyaKaydi _satirdanKayda(Map<String, dynamic> s) {
    return KasaDosyaKaydi(
      id: s['id'] as String,
      mesajId: s['message_id'] as String,
      odaId: s['room_id'] as String,
      yukleyenId: s['uploader_id'] as String,
      dosyaAdi: s['file_name'] as String,
      mimeTipi: s['mime_type'] as String,
      boyutBayt: s['file_size_bytes'] as int,
      depolamaYolu: s['storage_path'] as String,
      depolamaKovasi: (s['storage_bucket'] as String?) ?? 'chat-media',
      etiketler: ((s['tags'] as List<dynamic>?) ?? const []).cast<String>(),
      yildizliMi: (s['is_vault_starred'] as bool?) ?? false,
      olusturulmaZamani: DateTime.parse(s['created_at'] as String),
    );
  }
}
