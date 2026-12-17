import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Takım modlarında 0 KB görsel yüküyle vektörel forma deseni (çubuklu,
/// parçalı veya kraliyet altın şeritli) + mat karartma filtresi çizer.
class FormaDesenCizici extends CustomPainter {
  /// [FormaDesenCizici] oluşturur.
  const FormaDesenCizici({required this.tokenlar});

  /// Aktif tema tokenları.
  final UygulamaRenkTokenlari tokenlar;

  @override
  void paint(Canvas canvas, Size size) {
    final tamAlan = Offset.zero & size;
    final birinci = tokenlar.formaBirinciRenk ?? tokenlar.zemin;
    final ikinci = tokenlar.formaIkinciRenk ?? tokenlar.gidenBalon;

    switch (tokenlar.desenTipi) {
      case FormaDesenTipi.duz:
        canvas.drawRect(tamAlan, Paint()..color = tokenlar.zemin);
        return;

      case FormaDesenTipi.dikeyCubuklu:
        _cizDikeyCubuklu(canvas, size, birinci, ikinci);
        _cizMatFiltre(canvas, tamAlan, 0.38);

      case FormaDesenTipi.parcali:
        _cizParcali(canvas, size, birinci, ikinci);
        _cizMatFiltre(canvas, tamAlan, 0.42);

      case FormaDesenTipi.kraliyetAltinSerit:
        _cizKraliyetAltinSerit(canvas, size, birinci, ikinci);

      case FormaDesenTipi.kareli:
        _cizKareli(canvas, size, birinci, ikinci);
        _cizMatFiltre(canvas, tamAlan, 0.36);

      case FormaDesenTipi.caprazCubuklu:
        _cizCaprazCubuklu(canvas, size, birinci, ikinci);
        _cizMatFiltre(canvas, tamAlan, 0.38);
    }
  }

  void _cizKareli(Canvas canvas, Size size, Color c1, Color c2) {
    const sutunSayisi = 6;
    final kareBoyut = size.width / sutunSayisi;
    final satirSayisi = (size.height / kareBoyut).ceil() + 1;
    final boya1 = Paint()..color = c1;
    final boya2 = Paint()..color = c2;
    for (var r = 0; r < satirSayisi; r++) {
      for (var c = 0; c < sutunSayisi; c++) {
        canvas.drawRect(
          Rect.fromLTWH(
            c * kareBoyut,
            r * kareBoyut,
            kareBoyut + 0.5,
            kareBoyut + 0.5,
          ),
          (r + c).isEven ? boya1 : boya2,
        );
      }
    }
  }

  void _cizCaprazCubuklu(Canvas canvas, Size size, Color c1, Color c2) {
    canvas.drawRect(Offset.zero & size, Paint()..color = c1);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(0.45);
    final genislik = size.width + size.height;
    const serit = 48.0;
    final boya2 = Paint()..color = c2;
    for (var x = -genislik; x < genislik; x += serit * 2) {
      canvas.drawRect(
        Rect.fromLTWH(x, -genislik, serit, genislik * 2),
        boya2,
      );
    }
    canvas.restore();
  }

  void _cizDikeyCubuklu(Canvas canvas, Size size, Color c1, Color c2) {
    const seritSayisi = 7;
    final seritGenislik = size.width / seritSayisi;
    for (var i = 0; i < seritSayisi; i++) {
      final boya = Paint()..color = i.isEven ? c1 : c2;
      canvas.drawRect(
        Rect.fromLTWH(i * seritGenislik, 0, seritGenislik + 0.5, size.height),
        boya,
      );
    }
  }

  void _cizParcali(Canvas canvas, Size size, Color sol, Color sag) {
    final yari = size.width / 2;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, yari + 0.5, size.height),
      Paint()..color = sol,
    );
    canvas.drawRect(
      Rect.fromLTWH(yari, 0, yari, size.height),
      Paint()..color = sag,
    );
  }

  void _cizKraliyetAltinSerit(Canvas canvas, Size size, Color beyaz, Color altin) {
    canvas.drawRect(Offset.zero & size, Paint()..color = beyaz);
    final seritBoya = Paint()..color = altin.withValues(alpha: 0.22);
    // Zarif dikey yan şeritler (Real Madrid forma kimliği)
    canvas.drawRect(Rect.fromLTWH(size.width * 0.08, 0, 10, size.height), seritBoya);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.92 - 10, 0, 10, size.height), seritBoya);
  }

  /// Göz yormayan lüks okunabilirlik için hafif koyu mat katman ekler.
  void _cizMatFiltre(Canvas canvas, Rect alan, double opaklik) {
    canvas.drawRect(
      alan,
      Paint()..color = Color.fromRGBO(6, 9, 16, opaklik),
    );
  }

  @override
  bool shouldRepaint(covariant FormaDesenCizici oldDelegate) {
    return oldDelegate.tokenlar != tokenlar;
  }
}
