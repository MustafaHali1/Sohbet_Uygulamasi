import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/medya_gorunurlugu_yoneticisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/r2_dosya_servisi.dart';

/// Tarayıcı (Chrome) ve veritabanı/storage URL'si GÖSTERMEDEN dosyaları yerel
/// `.nomedia` gizli önbelleğe indirip telefonun kendi uygulamasıyla (`open_filex`)
/// açan servis.
class DosyaIndirmeVeAcmaServisi {
  /// [DosyaIndirmeVeAcmaServisi] oluşturur.
  const DosyaIndirmeVeAcmaServisi({
    required R2DosyaServisi r2Servisi,
    required OzelMedyaOnbellekYoneticisi onbellek,
  })  : _r2 = r2Servisi,
        _onbellek = onbellek;

  final R2DosyaServisi _r2;
  final OzelMedyaOnbellekYoneticisi _onbellek;

  /// Dosyayı yerelde varsa direkt, yoksa canlı ilerlemeyle indirip yerel
  /// uygulamada (`OpenFilex.open`) açar.
  Future<Sonuc<String>> indirVeYereldeAc({
    required String odaId,
    required String depolamaYolu,
    required String dosyaAdi,
    String depolamaKovasi = 'chat-media',
    void Function(double yuzde)? ilerlemeBildir,
  }) async {
    try {
      final guvenliAd = dosyaAdi.replaceAll(RegExp(r'[^\w\.\-\s]'), '_');
      final klasor = await _onbellek.ozelMedyaKokDiziniHazirla();
      final hedefYol = p.join(
        klasor.path,
        '${depolamaYolu.hashCode.abs()}_$guvenliAd',
      );
      final hedefDosya = File(hedefYol);

      if (!hedefDosya.existsSync() || await hedefDosya.length() == 0) {
        final urlSonuc = await _r2.indirmeUrlUret(
          odaId: odaId,
          depolamaYolu: depolamaYolu,
          depolamaKovasi: depolamaKovasi,
        );
        if (urlSonuc case Basarisiz<String>(:final hata)) {
          return Basarisiz(hata);
        }
        final indirmeUrl = (urlSonuc as Basarili<String>).veri;

        final istek = http.Request('GET', Uri.parse(indirmeUrl));
        final yanit = await http.Client().send(istek);
        if (yanit.statusCode < 200 || yanit.statusCode >= 300) {
          return const Basarisiz(AgHatasi('Dosya sunucudan indirilemedi.'));
        }

        final toplam = yanit.contentLength ?? 0;
        var inen = 0;
        final geciciDosya = File('$hedefYol.part');
        final yazici = geciciDosya.openWrite();
        try {
          await for (final parca in yanit.stream) {
            yazici.add(parca);
            inen += parca.length;
            if (toplam > 0) {
              ilerlemeBildir?.call((inen / toplam).clamp(0.0, 1.0));
            }
          }
          await yazici.flush();
          await yazici.close();
          await geciciDosya.rename(hedefYol);
        } on Object {
          await yazici.close();
          if (geciciDosya.existsSync()) await geciciDosya.delete();
          rethrow;
        }
      }

      final acSonuc = await OpenFilex.open(hedefYol);
      if (acSonuc.type != ResultType.done) {
        return Basarisiz(
          DogrulamaHatasi(
            'Bu dosya türünü açabilecek bir uygulama bulunamadı (${acSonuc.message}).',
          ),
        );
      }
      return Basarili(hedefYol);
    } on Object catch (e) {
      return Basarisiz(AgHatasi('Dosya açılamadı.', e.toString()));
    }
  }
}
