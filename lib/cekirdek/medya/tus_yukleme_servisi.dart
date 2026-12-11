import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/dosya_guvenlik_dogrulayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';

/// Algoritma 3: Supabase Storage TUS 1.0.0 (6 MB Parçalı / Resumable) Yükleyici.
///
/// - Önce [DosyaGuvenlikDogrulayici] ile 50 MB + Magic Byte doğrulaması yapar.
/// - Ağ kopsa bile `HEAD` sorgusuyla kalınan bayt konumundan devam eder.
/// - Kullanıcı iptal ederse `DELETE` ile yarım oturumu sunucudan temizler.
class TusYuklemeServisi {
  /// [TusYuklemeServisi] oluşturur.
  TusYuklemeServisi({
    required String supabaseUrl,
    http.Client? httpIstemci,
    DosyaGuvenlikDogrulayici dogrulayici = const DosyaGuvenlikDogrulayici(),
  })  : _supabaseUrl = supabaseUrl,
        _http = httpIstemci ?? http.Client(),
        _dogrulayici = dogrulayici;

  final String _supabaseUrl;
  final http.Client _http;
  final DosyaGuvenlikDogrulayici _dogrulayici;

  /// Aynı dosya + oda için kararlı TUS parmak izi (SHA-256) üretir.
  String parmakIziUret({
    required String dosyaYolu,
    required int dosyaBoyutuBayt,
    required String odaId,
  }) {
    final ham = utf8.encode('$dosyaYolu|$dosyaBoyutuBayt|$odaId');
    return sha256.convert(ham).toString();
  }

  /// Dosyayı 6 MB parçalar halinde Supabase Private Storage'a yükler.
  Future<Sonuc<String>> parcaliYukle({
    required File dosya,
    required String dosyaAdi,
    required String odaId,
    required String depolamaYolu,
    required String kullaniciJwt,
    required void Function(double yuzde) ilerlemeBildir,
    String? mevcutYuklemeUrl,
    bool Function()? iptalEdildiMi,
  }) async {
    if (!dosya.existsSync()) {
      return const Basarisiz(DogrulamaHatasi('Seçilen dosya cihazda bulunamadı.'));
    }

    final toplamBoyut = await dosya.length();
    final ilkBaytlar = await _ilkBaytlariOku(dosya, 12);
    final dogrulama = _dogrulayici.dogrula(
      dosyaAdi: dosyaAdi,
      dosyaBoyutuBayt: toplamBoyut,
      baslikBaytlari: ilkBaytlar,
    );

    if (dogrulama case Basarisiz<String>(:final hata)) {
      return Basarisiz(hata);
    }
    final mimeTipi = (dogrulama as Basarili<String>).veri;

    try {
      var yuklemeUrl = mevcutYuklemeUrl;
      var konum = 0;

      if (yuklemeUrl != null && yuklemeUrl.isNotEmpty) {
        konum = await _sunucuKonumunuSorgula(yuklemeUrl, kullaniciJwt);
      } else {
        yuklemeUrl = await _tusOturumuOlustur(
          toplamBoyut: toplamBoyut,
          depolamaYolu: depolamaYolu,
          mimeTipi: mimeTipi,
          kullaniciJwt: kullaniciJwt,
        );
      }

      final acikDosya = await dosya.open();
      try {
        while (konum < toplamBoyut) {
          if (iptalEdildiMi?.call() ?? false) {
            await _tusOturumunuSil(yuklemeUrl, kullaniciJwt);
            return const Basarisiz(CakismaHatasi('Dosya yükleme iptal edildi.'));
          }

          await acikDosya.setPosition(konum);
          final parca = await acikDosya.read(UygulamaSinirlari.tusParcaBoyutuBayt);
          konum = await _parcaGonder(
            yuklemeUrl: yuklemeUrl,
            konum: konum,
            parca: parca,
            kullaniciJwt: kullaniciJwt,
          );
          ilerlemeBildir((konum / toplamBoyut).clamp(0.0, 1.0));
        }
      } finally {
        await acikDosya.close();
      }

      return Basarili(depolamaYolu);
    } on Object catch (e) {
      return Basarisiz(
        AgHatasi('Dosya yüklenirken bağlantı kesildi.', e.toString()),
      );
    }
  }

  Future<Uint8List> _ilkBaytlariOku(File dosya, int adet) async {
    final acik = await dosya.open();
    try {
      return await acik.read(adet);
    } finally {
      await acik.close();
    }
  }

  Future<String> _tusOturumuOlustur({
    required int toplamBoyut,
    required String depolamaYolu,
    required String mimeTipi,
    required String kullaniciJwt,
  }) async {
    final ucNokta = Uri.parse('$_supabaseUrl/storage/v1/upload/resumable');
    final ustveri = [
      'bucketName ${base64Encode(utf8.encode('chat-media'))}',
      'objectName ${base64Encode(utf8.encode(depolamaYolu))}',
      'contentType ${base64Encode(utf8.encode(mimeTipi))}',
      'cacheControl ${base64Encode(utf8.encode('3600'))}',
    ].join(',');

    final yanit = await _http.post(
      ucNokta,
      headers: {
        'Authorization': 'Bearer $kullaniciJwt',
        'Tus-Resumable': '1.0.0',
        'Upload-Length': '$toplamBoyut',
        'Upload-Metadata': ustveri,
        'x-upsert': 'false',
      },
    );

    final konumBasligi = yanit.headers['location'];
    if (yanit.statusCode != 201 || konumBasligi == null) {
      throw HttpException('TUS oturumu açılamadı: ${yanit.statusCode}');
    }
    return konumBasligi;
  }

  Future<int> _sunucuKonumunuSorgula(String url, String jwt) async {
    final yanit = await _http.head(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $jwt', 'Tus-Resumable': '1.0.0'},
    );
    return int.tryParse(yanit.headers['upload-offset'] ?? '0') ?? 0;
  }

  Future<int> _parcaGonder({
    required String yuklemeUrl,
    required int konum,
    required Uint8List parca,
    required String kullaniciJwt,
  }) async {
    final yanit = await _http.patch(
      Uri.parse(yuklemeUrl),
      headers: {
        'Authorization': 'Bearer $kullaniciJwt',
        'Tus-Resumable': '1.0.0',
        'Upload-Offset': '$konum',
        'Content-Type': 'application/offset+octet-stream',
      },
      body: parca,
    );

    if (yanit.statusCode != 204) {
      throw HttpException('TUS parça gönderimi başarısız: ${yanit.statusCode}');
    }
    return int.tryParse(yanit.headers['upload-offset'] ?? '') ??
        (konum + parca.length);
  }

  Future<void> _tusOturumunuSil(String url, String jwt) async {
    try {
      await _http.delete(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $jwt', 'Tus-Resumable': '1.0.0'},
      );
    } on Object {
      // İptal temizliği sessizce yoksayılır.
    }
  }
}
