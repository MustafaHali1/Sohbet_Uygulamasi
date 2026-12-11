import 'dart:io';

import 'package:gal/gal.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';

/// Algoritma 4: `.nomedia` korumalı özel uygulama önbelleği ve 500 MB LRU
/// temizleyici.
///
/// Katman 7: Medya Görünürlüğü kapalıyken indirilen dosyalar yalnızca bu
/// dizinde durur ve telefon galerisinde ASLA görünmez.
class OzelMedyaOnbellekYoneticisi {
  /// [OzelMedyaOnbellekYoneticisi] oluşturur.
  OzelMedyaOnbellekYoneticisi({
    Future<Directory> Function()? kokDizinSaglayici,
    int azamiBayt = UygulamaSinirlari.azamiYerelOnbellekBayt,
  })  : _kokDizinSaglayici = kokDizinSaglayici ?? getApplicationSupportDirectory,
        _azamiBayt = azamiBayt;

  final Future<Directory> Function() _kokDizinSaglayici;
  final int _azamiBayt;

  /// Özel medya kök dizinini oluşturur ve Android galeri taramasını engellemek
  /// için `.nomedia` dosyasını yerleştirir.
  Future<Directory> ozelMedyaKokDiziniHazirla() async {
    final destekDizini = await _kokDizinSaglayici();
    final medyaDizini = Directory(p.join(destekDizini.path, 'private_media'));
    if (!medyaDizini.existsSync()) {
      await medyaDizini.create(recursive: true);
    }

    final nomedia = File(p.join(medyaDizini.path, '.nomedia'));
    if (!nomedia.existsSync()) {
      await nomedia.create();
    }
    return medyaDizini;
  }

  /// Verilen oda ve ek kimliği için yerel önbellek dosya yolunu üretir.
  Future<File> hedefDosyaYolu({
    required String odaId,
    required String ekId,
    required String uzanti,
  }) async {
    final kok = await ozelMedyaKokDiziniHazirla();
    final odaDizini = Directory(p.join(kok.path, odaId));
    if (!odaDizini.existsSync()) {
      await odaDizini.create(recursive: true);
    }
    return File(p.join(odaDizini.path, '$ekId.$uzanti'));
  }

  /// Geçici `.part` dosyasının boyutunu doğrulayıp atomik olarak hedefe taşır.
  Future<Sonuc<File>> atomikTamamla({
    required File geciciPartDosyasi,
    required File hedefDosya,
    required int beklenenBoyutBayt,
  }) async {
    if (!geciciPartDosyasi.existsSync()) {
      return const Basarisiz(AgHatasi('İndirilen geçici dosya bulunamadı.'));
    }

    final gercekBoyut = await geciciPartDosyasi.length();
    if (gercekBoyut != beklenenBoyutBayt) {
      await geciciPartDosyasi.delete();
      return const Basarisiz(
        AgHatasi('Dosya eksik indirildi, lütfen tekrar deneyin.'),
      );
    }

    final tasinan = await geciciPartDosyasi.rename(hedefDosya.path);
    await lruSiniriniUygula();
    return Basarili(tasinan);
  }

  /// Toplam yerel önbellek 500 MB'ı aşarsa en eski erişilen dosyaları siler.
  Future<int> lruSiniriniUygula() async {
    final kok = await ozelMedyaKokDiziniHazirla();
    final dosyalar = <File>[];

    await for (final varlik in kok.list(recursive: true, followLinks: false)) {
      if (varlik is File && p.basename(varlik.path) != '.nomedia') {
        dosyalar.add(varlik);
      }
    }

    final bilgiler = <(File dosya, DateTime sonErisim, int boyut)>[];
    var toplamBayt = 0;
    for (final f in dosyalar) {
      final stat = await f.stat();
      toplamBayt += stat.size;
      bilgiler.add((f, stat.accessed, stat.size));
    }

    if (toplamBayt <= _azamiBayt) return 0;

    bilgiler.sort((a, b) => a.$2.compareTo(b.$2));
    var silinenAdet = 0;
    for (final kayit in bilgiler) {
      if (toplamBayt <= _azamiBayt) break;
      await kayit.$1.delete();
      toplamBayt -= kayit.$3;
      silinenAdet++;
    }
    return silinenAdet;
  }

  /// Belirli bir odanın yerel önbellek boyutunu bayt cinsinden hesaplar.
  Future<int> odaOnbellekBoyutuBayt(String odaId) async {
    final kok = await ozelMedyaKokDiziniHazirla();
    final odaDizini = Directory(p.join(kok.path, odaId));
    if (!odaDizini.existsSync()) return 0;

    var toplam = 0;
    await for (final varlik in odaDizini.list(recursive: true)) {
      if (varlik is File) {
        toplam += await varlik.length();
      }
    }
    return toplam;
  }

  /// Yalnızca belirtilen odanın yerel önbelleğini temizler (bulut/galeri etkilenmez).
  Future<void> odaOnbelleginiTemizle(String odaId) async {
    final kok = await ozelMedyaKokDiziniHazirla();
    final odaDizini = Directory(p.join(kok.path, odaId));
    if (odaDizini.existsSync()) {
      await odaDizini.delete(recursive: true);
    }
  }
}

/// Medya Görünürlüğü (Galeriye Kaydet: Açık / Kapalı) karar ve aktarım motoru.
class MedyaGorunurluguYoneticisi {
  /// [MedyaGorunurluguYoneticisi] oluşturur.
  const MedyaGorunurluguYoneticisi();

  /// Oda bazlı ezme varsa onu, yoksa global kullanıcı tercihini uygular.
  static bool etkinGorunurlukHesapla({
    required bool? odaEzmesi,
    required bool globalVarsayilan,
  }) {
    return odaEzmesi ?? globalVarsayilan;
  }

  /// Etkin görünürlük açıksa indirilen görsel/videoyu cihaz galerisine kopyalar.
  Future<bool> gerekiyorsaGaleriyeKaydet({
    required String dosyaYolu,
    required String mimeTipi,
    required bool? odaEzmesi,
    required bool globalVarsayilan,
  }) async {
    final acikMi = etkinGorunurlukHesapla(
      odaEzmesi: odaEzmesi,
      globalVarsayilan: globalVarsayilan,
    );
    if (!acikMi) return false;

    try {
      if (mimeTipi.startsWith('image/')) {
        await Gal.putImage(dosyaYolu, album: 'SohbetUygulamasi');
        return true;
      }
      if (mimeTipi.startsWith('video/')) {
        await Gal.putVideo(dosyaYolu, album: 'SohbetUygulamasi');
        return true;
      }
      return false;
    } on Object catch (e, s) {
      UygulamaLoglayici.hata(
        'Galeriye kaydetme başarısız oldu.',
        hataNesnesi: e,
        yiginIzi: s,
        kaynak: 'MedyaGorunurluguYoneticisi',
      );
      return false;
    }
  }
}
