import 'dart:io';

import 'package:gal/gal.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/dosya_guvenlik_dogrulayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/tus_yukleme_servisi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Yükleme çıktısı (hangi kovaya yüklendiği ve yol bilgisi).
class DosyaYuklemeSonucu {
  /// [DosyaYuklemeSonucu] oluşturur.
  const DosyaYuklemeSonucu({
    required this.depolamaKovasi,
    required this.depolamaYolu,
    required this.mimeTipi,
  });

  /// `'r2'` (Cloudflare R2) veya `'chat-media'` (Supabase yedek kova).
  final String depolamaKovasi;
  final String depolamaYolu;
  final String mimeTipi;
}

/// Cloudflare R2 (`r2-presign` Edge Function — maks. 500 MB, sıfır egress)
/// öncelikli dosya yükleme ve imzalı indirme URL'si servisi.
///
/// Sunucuda R2 gizli anahtarları henüz tanımlanmadıysa (`503`), 50 MB altı
/// dosyalar için kesintisiz olarak [TusYuklemeServisi] (`chat-media`) yedeğine düşer.
class R2DosyaServisi {
  /// [R2DosyaServisi] oluşturur.
  R2DosyaServisi({
    required SupabaseClient istemci,
    required TusYuklemeServisi tusYedek,
    DosyaGuvenlikDogrulayici dogrulayici = const DosyaGuvenlikDogrulayici(),
  })  : _istemci = istemci,
        _tusYedek = tusYedek,
        _dogrulayici = dogrulayici;

  final SupabaseClient _istemci;
  final TusYuklemeServisi _tusYedek;
  final DosyaGuvenlikDogrulayici _dogrulayici;

  /// Dosyayı önce Cloudflare R2'ye (500 MB'a kadar) yüklemeyi dener; R2 henüz
  /// yapılandırılmadıysa Supabase `chat-media` TUS yedeğini kullanır.
  Future<Sonuc<DosyaYuklemeSonucu>> dosyaYukle({
    required File dosya,
    required String dosyaAdi,
    required String odaId,
    required String depolamaYolu,
    required void Function(double yuzde) ilerlemeBildir,
    bool Function()? iptalEdildiMi,
  }) async {
    if (!dosya.existsSync()) {
      return const Basarisiz(DogrulamaHatasi('Seçilen dosya cihazda bulunamadı.'));
    }

    final toplamBoyut = await dosya.length();
    final acik = await dosya.open();
    final ilkBaytlar = await acik.read(12);
    await acik.close();

    final dogrulama = _dogrulayici.dogrula(
      dosyaAdi: dosyaAdi,
      dosyaBoyutuBayt: toplamBoyut,
      baslikBaytlari: ilkBaytlar,
    );
    if (dogrulama case Basarisiz<String>(:final hata)) {
      return Basarisiz(hata);
    }
    final mimeTipi = (dogrulama as Basarili<String>).veri;

    // 1. Cloudflare R2 Presigned PUT URL iste
    try {
      final yanit = await _istemci.functions.invoke(
        'r2-presign',
        body: {
          'action': 'upload',
          'room_id': odaId,
          'object_key': depolamaYolu,
          'content_type': mimeTipi,
          'file_size_bytes': toplamBoyut,
        },
      );
      if (yanit.status == 200 && yanit.data is Map) {
        final veri = yanit.data as Map<String, dynamic>;
        final url = veri['url'] as String?;
        if (url != null && url.isNotEmpty) {
          final akis = http.StreamedRequest('PUT', Uri.parse(url));
          akis.headers['Content-Type'] = mimeTipi;
          akis.contentLength = toplamBoyut;

          var gonderilen = 0;
          final dosyaAkisi = dosya.openRead();
          final yanitGelecegi = akis.send();

          await for (final parca in dosyaAkisi) {
            if (iptalEdildiMi?.call() ?? false) {
              await akis.sink.close();
              return const Basarisiz(CakismaHatasi('Dosya yükleme iptal edildi.'));
            }
            akis.sink.add(parca);
            gonderilen += parca.length;
            ilerlemeBildir((gonderilen / toplamBoyut).clamp(0.0, 1.0));
          }
          await akis.sink.close();
          final r2Yanit = await yanitGelecegi;
          if (r2Yanit.statusCode >= 200 && r2Yanit.statusCode < 300) {
            return Basarili(
              DosyaYuklemeSonucu(
                depolamaKovasi: 'r2',
                depolamaYolu: depolamaYolu,
                mimeTipi: mimeTipi,
              ),
            );
          }
        }
      }
    } on Object {
      // R2 henüz yapılandırılmamışsa (503) aşağıdaki Supabase TUS yedeğine düşer
    }

    // 2. Yedek: Supabase `chat-media` (50 MB sınırı)
    if (toplamBoyut > 52428800) {
      return const Basarisiz(
        DogrulamaHatasi(
          '50 MB üzeri dosyalar için Cloudflare R2 anahtarlarının tanımlanması gerekiyor.',
        ),
      );
    }

    final jwt = _istemci.auth.currentSession?.accessToken;
    if (jwt == null) return const Basarisiz(KimlikHatasi());

    final tus = await _tusYedek.parcaliYukle(
      dosya: dosya,
      dosyaAdi: dosyaAdi,
      odaId: odaId,
      depolamaYolu: depolamaYolu,
      kullaniciJwt: jwt,
      ilerlemeBildir: ilerlemeBildir,
      iptalEdildiMi: iptalEdildiMi,
    );
    return switch (tus) {
      Basarili<String>(:final veri) => Basarili(
          DosyaYuklemeSonucu(
            depolamaKovasi: 'chat-media',
            depolamaYolu: veri,
            mimeTipi: mimeTipi,
          ),
        ),
      Basarisiz<String>(:final hata) => Basarisiz(hata),
    };
  }

  /// Hem R2 (`'r2'`) hem de eski Supabase (`'chat-media'`) dosyaları için
  /// imzalı indirme URL'si üretir.
  Future<Sonuc<String>> indirmeUrlUret({
    required String odaId,
    required String depolamaYolu,
    String depolamaKovasi = 'chat-media',
  }) async {
    if (depolamaKovasi == 'r2') {
      try {
        final yanit = await _istemci.functions.invoke(
          'r2-presign',
          body: {
            'action': 'download',
            'room_id': odaId,
            'object_key': depolamaYolu,
          },
        );
        if (yanit.status == 200 && yanit.data is Map) {
          final url = (yanit.data as Map<String, dynamic>)['url'] as String?;
          if (url != null && url.isNotEmpty) return Basarili(url);
        }
        return const Basarisiz(
          AgHatasi('Dosya indirme bağlantısı oluşturulamadı.'),
        );
      } on Object catch (e) {
        return Basarisiz(AgHatasi('R2 bağlantı hatası.', e.toString()));
      }
    }

    try {
      final url = await _istemci.storage
          .from('chat-media')
          .createSignedUrl(depolamaYolu, 3600);
      return Basarili(url);
    } on Object catch (e) {
      return Basarisiz(AgHatasi('Dosya bağlantısı alınamadı.', e.toString()));
    }
  }

  /// Yerel dosyayı veya uzak imzalı URL'yi indirerek cihaz galerisine kaydeder.
  Future<Sonuc<void>> galeriyeKaydet({
    String? yerelYol,
    String? uzakUrl,
    required bool videoMu,
  }) async {
    try {
      var yol = yerelYol;
      if (yol == null || !File(yol).existsSync()) {
        if (uzakUrl == null || uzakUrl.isEmpty) {
          return const Basarisiz(
            DogrulamaHatasi('Kaydedilecek medya kaynağı bulunamadı.'),
          );
        }
        final yanit = await http.get(Uri.parse(uzakUrl));
        if (yanit.statusCode != 200) {
          return const Basarisiz(AgHatasi('Medya indirilemedi.'));
        }
        final gecici = await getTemporaryDirectory();
        final uzanti = videoMu ? '.mp4' : '.jpg';
        yol = p.join(
          gecici.path,
          'gal_${DateTime.now().millisecondsSinceEpoch}$uzanti',
        );
        await File(yol).writeAsBytes(yanit.bodyBytes);
      }

      if (videoMu) {
        await Gal.putVideo(yol);
      } else {
        await Gal.putImage(yol);
      }
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(BilinmeyenHata('Galeriye kaydedilemedi: $e'));
    }
  }
}
