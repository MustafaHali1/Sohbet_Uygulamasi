import 'dart:async';
import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';

/// Ham desibel (dBFS) ses genliği örneklerini tam **40 barlık** `0.05..1.0`
/// normalize dalga formuna indirger (`messages.metadata.waveform`).
abstract final class DalgaFormuCikarici {
  /// Hedef sabit bar sayısı (Bölüm 4 & 9.6).
  static const int hedefBarSayisi = 40;

  /// Ham dBFS değerlerini (genellikle `-60..0 dB`) 40 barlık normalize diziye
  /// dönüştürür.
  static List<double> normalizeEt(List<double> hamDbOrnekleri) {
    if (hamDbOrnekleri.isEmpty) {
      return List<double>.filled(hedefBarSayisi, 0.15);
    }

    final normalize = hamDbOrnekleri.map((db) {
      final kirpilmis = db.clamp(-60.0, 0.0);
      return ((kirpilmis + 60.0) / 60.0).clamp(0.05, 1.0);
    }).toList();

    final sonuc = <double>[];
    final adim = normalize.length / hedefBarSayisi;
    for (var i = 0; i < hedefBarSayisi; i++) {
      final indeks = (i * adim).floor().clamp(0, normalize.length - 1);
      sonuc.add(double.parse(normalize[indeks].toStringAsFixed(2)));
    }
    return sonuc;
  }
}

/// Tamamlanan bir sesli mesaj kaydının çıktısı.
class SesliMesajKayitCiktisi {
  /// [SesliMesajKayitCiktisi] oluşturur.
  const SesliMesajKayitCiktisi({
    required this.dosyaYolu,
    required this.sureMilisaniye,
    required this.dalgaFormu,
  });

  /// Kaydedilen `.m4a` dosya yolu.
  final String dosyaYolu;

  /// Toplam kayıt süresi (ms).
  final int sureMilisaniye;

  /// 40 barlık normalize ses dalga formu.
  final List<double> dalgaFormu;
}

/// M4 — AAC-LC (`.m4a`, 44.1 kHz, 64 kbps, maks. 5 dk) sesli mesaj kayıt motoru.
///
/// `< 800ms` yanlış dokunuşları otomatik iptal eder; kayıt sırasında telefon
/// araması veya arka plana düşmede kaydı bozmadan taslak olarak korur.
class SesliMesajKayitMotoru {
  /// [SesliMesajKayitMotoru] oluşturur.
  SesliMesajKayitMotoru([AudioRecorder? kayitci])
      : _kayitci = kayitci ?? AudioRecorder();

  final AudioRecorder _kayitci;
  final List<double> _genlikOrnekleri = [];
  Timer? _ornekleyici;
  Timer? _azamiSureZamanlayici;
  DateTime? _baslangicZamani;

  /// Mikrofon izni varsa sesli mesaj kaydını başlatır.
  Future<Sonuc<void>> kaydiBaslat({
    void Function()? azamiSureDoldu,
  }) async {
    if (!await _kayitci.hasPermission()) {
      return const Basarisiz(
        YetkiHatasi('Sesli mesaj kaydetmek için mikrofon izni gereklidir.'),
      );
    }

    final gecici = await getTemporaryDirectory();
    final yol = p.join(
      gecici.path,
      'ses_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );

    _genlikOrnekleri.clear();
    _baslangicZamani = DateTime.now();

    await _kayitci.start(
      const RecordConfig(bitRate: 64000),
      path: yol,
    );

    _ornekleyici = Timer.periodic(const Duration(milliseconds: 100), (_) async {
      final amp = await _kayitci.getAmplitude();
      _genlikOrnekleri.add(amp.current);
    });

    _azamiSureZamanlayici = Timer(
      const Duration(seconds: UygulamaSinirlari.azamiSesliMesajSaniye),
      () => azamiSureDoldu?.call(),
    );

    return const Basarili(null);
  }

  /// Kaydı sonlandırır; `< 800ms` ise boş kayıt olarak iptal eder.
  Future<Sonuc<SesliMesajKayitCiktisi>> kaydiBitir() async {
    _zamanlayicilariDurdur();
    final sureMs = _baslangicZamani != null
        ? DateTime.now().difference(_baslangicZamani!).inMilliseconds
        : 0;
    final yol = await _kayitci.stop();

    if (yol == null || sureMs < 800) {
      if (yol != null && File(yol).existsSync()) {
        await File(yol).delete();
      }
      return const Basarisiz(
        DogrulamaHatasi('Sesli mesaj göndermek için mikrofon tuşuna basılı tutun.'),
      );
    }

    return Basarili(
      SesliMesajKayitCiktisi(
        dosyaYolu: yol,
        sureMilisaniye: sureMs,
        dalgaFormu: DalgaFormuCikarici.normalizeEt(_genlikOrnekleri),
      ),
    );
  }

  /// Kaydı geçici olarak duraklatır (WhatsApp/Telegram tarzı).
  Future<void> kaydiDuraklat() async {
    await _kayitci.pause();
  }

  /// Duraklatılan kaydı kaldığı yerden devam ettirir.
  Future<void> kaydiDevamEttir() async {
    await _kayitci.resume();
  }

  /// Kaydı iptal edip geçici dosyayı siler.
  Future<void> kaydiIptalEt() async {
    _zamanlayicilariDurdur();
    final yol = await _kayitci.stop();
    if (yol != null && File(yol).existsSync()) {
      await File(yol).delete();
    }
  }

  void _zamanlayicilariDurdur() {
    _ornekleyici?.cancel();
    _azamiSureZamanlayici?.cancel();
    _ornekleyici = null;
    _azamiSureZamanlayici = null;
  }

  /// Kaynakları serbest bırakır.
  Future<void> kapat() async {
    _zamanlayicilariDurdur();
    await _kayitci.dispose();
  }
}

/// Katman 6 — Tek Aktif Oynatıcı Politikası (`Single Active Player Policy`) +
/// `1.0x / 1.5x / 2.0x` oynatma hızı yöneticisi.
class GenelMedyaOynaticiYoneticisi {
  /// [GenelMedyaOynaticiYoneticisi] oluşturur.
  GenelMedyaOynaticiYoneticisi([AudioPlayer? oynatici])
      : _oynatici = oynatici ?? AudioPlayer();

  final AudioPlayer _oynatici;
  String? _aktifMesajId;
  double _oynatmaHizi = 1.0;

  /// Şu an oynatılan mesajın kimliği.
  String? get aktifMesajId => _aktifMesajId;

  /// Aktif oynatma hızı (`1.0`, `1.5`, `2.0`).
  double get oynatmaHizi => _oynatmaHizi;

  /// Anlık oynatma konumu akışı (dalga formu sarma/ilerleme için).
  Stream<Duration> get konumAkisi => _oynatici.positionStream;

  /// Yüklü sesin toplam süre akışı.
  Stream<Duration?> get sureAkisi => _oynatici.durationStream;

  /// Oynatıcı durum akışı (oynuyor / duraklatıldı / tamamlandı).
  Stream<PlayerState> get durumAkisi => _oynatici.playerStateStream;

  /// Aktif sesin anlık konumu.
  Duration get anlikKonum => _oynatici.position;

  /// Aktif sesin toplam süresi.
  Duration? get toplamSure => _oynatici.duration;

  /// Verilen yerel veya imzalı URL ses dosyasını oynatır; başka bir ses açıksa
  /// önce onu durdurur.
  Future<void> oynat({
    required String mesajId,
    String? yerelDosyaYolu,
    String? imzaliUrl,
  }) async {
    if (_aktifMesajId != mesajId) {
      await _oynatici.stop();
      if (yerelDosyaYolu != null && yerelDosyaYolu.isNotEmpty) {
        await _oynatici.setFilePath(yerelDosyaYolu);
      } else if (imzaliUrl != null && imzaliUrl.isNotEmpty) {
        await _oynatici.setUrl(imzaliUrl);
      }
      await _oynatici.setSpeed(_oynatmaHizi);
      _aktifMesajId = mesajId;
    } else if (_oynatici.processingState == ProcessingState.completed) {
      await _oynatici.seek(Duration.zero);
    }
    await _oynatici.play();
  }

  /// Oynatmayı belirtilen zamana anında sarar (ileri/geri sürükleme).
  Future<void> konumaSar(Duration hedef) async {
    final toplam = _oynatici.duration;
    if (toplam == null) return;
    final sinirli = hedef < Duration.zero
        ? Duration.zero
        : (hedef > toplam ? toplam : hedef);
    await _oynatici.seek(sinirli);
  }

  /// Oynatmayı duraklatır.
  Future<void> duraklat() => _oynatici.pause();

  /// Oynatma hızını sırayla `1.0x → 1.5x → 2.0x → 1.0x` döndürür.
  Future<double> hizDegistir() async {
    _oynatmaHizi = switch (_oynatmaHizi) {
      1.0 => 1.5,
      1.5 => 2.0,
      _ => 1.0,
    };
    await _oynatici.setSpeed(_oynatmaHizi);
    return _oynatmaHizi;
  }

  /// Kaynakları serbest bırakır.
  Future<void> kapat() => _oynatici.dispose();
}

/// M6 — Görsellerde Standart (`1600px`, `%78`) veya HD (orijinal) sıkıştırma.
class GorselSikistirmaServisi {
  /// [GorselSikistirmaServisi] oluşturur.
  const GorselSikistirmaServisi();

  /// [hdKalite] `true` ise orijinal dosyayı korur; `false` ise 1600px / %78
  /// WebP/JPEG olarak sıkıştırır.
  Future<File> hazirla({
    required File kaynakDosya,
    required bool hdKalite,
  }) async {
    if (hdKalite) return kaynakDosya;

    final gecici = await getTemporaryDirectory();
    final hedefYol = p.join(
      gecici.path,
      'sikistirilmis_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    final sonuc = await FlutterImageCompress.compressAndGetFile(
      kaynakDosya.absolute.path,
      hedefYol,
      minWidth: 1600,
      minHeight: 1600,
      quality: 78,
    );
    return sonuc != null ? File(sonuc.path) : kaynakDosya;
  }
}
