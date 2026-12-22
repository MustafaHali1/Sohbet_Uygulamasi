import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Direct marka logosunu (`direct_brand_identity.md` Bölüm 2.1 SVG geometrisi)
/// çizen animasyon destekli vektörel logo bileşeni.
class DirectLogo extends StatelessWidget {
  /// [DirectLogo] oluşturur.
  const DirectLogo({
    this.boyut = 96,
    this.balonOlcek = 1.0,
    this.balonOpaklik = 1.0,
    this.okKaymaPx = 0.0,
    this.okOpaklik = 1.0,
    this.elmasParlama = 0.0,
    this.zeminGoster = true,
    super.key,
  });

  final double boyut;
  final double balonOlcek;
  final double balonOpaklik;
  final double okKaymaPx;
  final double okOpaklik;
  final double elmasParlama;
  final bool zeminGoster;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: boyut,
      height: boyut,
      child: CustomPaint(
        painter: _DirectLogoCizici(
          balonOlcek: balonOlcek,
          balonOpaklik: balonOpaklik,
          okKaymaPx: okKaymaPx,
          okOpaklik: okOpaklik,
          elmasParlama: elmasParlama,
          zeminGoster: zeminGoster,
          rtlMi: rtl,
        ),
      ),
    );
  }
}

class _DirectLogoCizici extends CustomPainter {
  const _DirectLogoCizici({
    required this.balonOlcek,
    required this.balonOpaklik,
    required this.okKaymaPx,
    required this.okOpaklik,
    required this.elmasParlama,
    required this.zeminGoster,
    required this.rtlMi,
  });

  final double balonOlcek;
  final double balonOpaklik;
  final double okKaymaPx;
  final double okOpaklik;
  final double elmasParlama;
  final bool zeminGoster;
  final bool rtlMi;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 512.0;

    // 1. AMOLED Zemin (#0A0A0A, rx: 112)
    if (zeminGoster) {
      final bgPaint = Paint()..color = const Color(0xFF0A0A0A);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(112 * s),
        ),
        bgPaint,
      );
    }

    canvas.save();
    if (rtlMi) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    // 2. Yeşil Konuşma Balonu (#13854E)
    canvas.save();
    final merkez = Offset(size.width / 2, size.height / 2);
    canvas.translate(merkez.dx, merkez.dy);
    canvas.scale(balonOlcek, balonOlcek);
    canvas.translate(-merkez.dx, -merkez.dy);

    final balon = Path()
      ..moveTo(124 * s, 176 * s)
      ..cubicTo(124 * s, 142.863 * s, 150.863 * s, 116 * s, 184 * s, 116 * s)
      ..lineTo(296 * s, 116 * s)
      ..lineTo(388 * s, 208 * s)
      ..lineTo(388 * s, 264 * s)
      ..lineTo(296 * s, 356 * s)
      ..lineTo(196 * s, 356 * s)
      ..lineTo(136 * s, 396 * s)
      ..lineTo(136 * s, 344 * s)
      ..cubicTo(128.4 * s, 333.2 * s, 124 * s, 320.1 * s, 124 * s, 306 * s)
      ..close();

    canvas.drawPath(
      balon,
      Paint()
        ..color = const Color(0xFF13854E).withValues(alpha: balonOpaklik),
    );
    canvas.restore();

    // 3. Beyaz Chevron Ok (#FAFAFA)
    if (okOpaklik > 0.01) {
      canvas.save();
      canvas.translate(okKaymaPx, 0);
      final ok = Path()
        ..moveTo(214 * s, 172 * s)
        ..lineTo(262 * s, 172 * s)
        ..lineTo(326 * s, 236 * s)
        ..lineTo(262 * s, 300 * s)
        ..lineTo(214 * s, 300 * s)
        ..lineTo(278 * s, 236 * s)
        ..close();

      canvas.drawPath(
        ok,
        Paint()
          ..color = const Color(0xFFFAFAFA).withValues(alpha: okOpaklik),
      );
      canvas.restore();
    }

    // 4. Kırmızı Elmas Vurgu (#D62839, x:366 y:214, w:32, h:32, rotate 45)
    canvas.save();
    canvas.translate(366 * s, 214 * s);
    canvas.rotate(math.pi / 4);
    final elmasOlcek = 1.0 + (elmasParlama * 0.22);
    canvas.scale(elmasOlcek, elmasOlcek);
    if (elmasParlama > 0.05) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(-4 * s, -4 * s, 40 * s, 40 * s),
          Radius.circular(8 * s),
        ),
        Paint()
          ..color = const Color(0xFFD62839).withValues(alpha: elmasParlama * 0.45)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, 32 * s, 32 * s),
        Radius.circular(4 * s),
      ),
      Paint()
        ..color = const Color(0xFFD62839).withValues(alpha: balonOpaklik),
    );
    canvas.restore();

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DirectLogoCizici oldDelegate) {
    return oldDelegate.balonOlcek != balonOlcek ||
        oldDelegate.balonOpaklik != balonOpaklik ||
        oldDelegate.okKaymaPx != okKaymaPx ||
        oldDelegate.okOpaklik != okOpaklik ||
        oldDelegate.elmasParlama != elmasParlama ||
        oldDelegate.zeminGoster != zeminGoster ||
        oldDelegate.rtlMi != rtlMi;
  }
}
