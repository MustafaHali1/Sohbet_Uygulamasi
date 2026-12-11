import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Tek bir çizim fırça darbesi.
class _FircaDarbesi {
  _FircaDarbesi({required this.noktalar, required this.renk, required this.kalinlik});

  final List<Offset> noktalar;
  final Color renk;
  final double kalinlik;
}

/// M5 — Etkileşimli Çizim Tahtası (Doodle) modal sayfası; çıktıyı PNG kaydeder.
class CizimTahtasiSayfasi extends StatefulWidget {
  /// [CizimTahtasiSayfasi] oluşturur.
  const CizimTahtasiSayfasi({super.key});

  /// Çizim tahtasını tam ekran dialog olarak açar ve kaydedilen PNG yolunu döner.
  static Future<String?> ac(BuildContext context) {
    return Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const CizimTahtasiSayfasi()),
    );
  }

  @override
  State<CizimTahtasiSayfasi> createState() => _CizimTahtasiSayfasiState();
}

class _CizimTahtasiSayfasiState extends State<CizimTahtasiSayfasi> {
  final _tuvalAnahtari = GlobalKey();
  final List<_FircaDarbesi> _darbeler = [];
  Color _aktifRenk = const Color(0xFF4F46E5);
  double _kalinlik = 4.0;
  bool _kaydediyor = false;

  static const _palet = [
    Color(0xFFF1F5F9),
    Color(0xFF4F46E5),
    Color(0xFF22C55E),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF38BDF8),
  ];

  Future<void> _pngOlarakGonder() async {
    if (_darbeler.isEmpty || _kaydediyor) return;
    setState(() => _kaydediyor = true);
    try {
      final sinir = _tuvalAnahtari.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (sinir == null) return;
      final goruntu = await sinir.toImage(pixelRatio: 2.0);
      final baytVerisi =
          await goruntu.toByteData(format: ui.ImageByteFormat.png);
      if (baytVerisi == null) return;

      final gecici = await getTemporaryDirectory();
      final dosyaYolu = p.join(
        gecici.path,
        'cizim_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await File(dosyaYolu).writeAsBytes(baytVerisi.buffer.asUint8List());
      if (mounted) Navigator.of(context).pop(dosyaYolu);
    } finally {
      if (mounted) setState(() => _kaydediyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    return Scaffold(
      backgroundColor: t.arkaPlan,
      appBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Çizim Tahtası', style: TextStyle(fontSize: 16)),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.undo2, size: 20, color: t.anaMetin),
            tooltip: 'Geri Al',
            onPressed: _darbeler.isEmpty
                ? null
                : () => setState(() => _darbeler.removeLast()),
          ),
          IconButton(
            icon: Icon(LucideIcons.trash2, size: 20, color: t.hataKirmizi),
            tooltip: 'Temizle',
            onPressed: _darbeler.isEmpty
                ? null
                : () => setState(_darbeler.clear),
          ),
          TextButton(
            onPressed: _darbeler.isEmpty || _kaydediyor ? null : _pngOlarakGonder,
            child: Text(
              _kaydediyor ? 'Kaydediliyor' : 'Gönder',
              style: TextStyle(
                color: t.anaVurgu,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: RepaintBoundary(
                  key: _tuvalAnahtari,
                  child: GestureDetector(
                    onPanStart: (d) {
                      setState(() {
                        _darbeler.add(
                          _FircaDarbesi(
                            noktalar: [d.localPosition],
                            renk: _aktifRenk,
                            kalinlik: _kalinlik,
                          ),
                        );
                      });
                    },
                    onPanUpdate: (d) {
                      setState(() {
                        _darbeler.last.noktalar.add(d.localPosition);
                      });
                    },
                    child: Container(
                      color: t.yuzey,
                      width: double.infinity,
                      height: double.infinity,
                      child: CustomPaint(painter: _CizimCizici(_darbeler)),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: t.yuzey,
              child: Row(
                children: [
                  for (final r in _palet)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () => setState(() => _aktifRenk = r),
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: r,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _aktifRenk == r
                                  ? t.anaVurgu
                                  : t.inceKenarlik,
                              width: _aktifRenk == r ? 3 : 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  const Spacer(),
                  SizedBox(
                    width: 90,
                    child: Slider(
                      value: _kalinlik,
                      min: 2,
                      max: 12,
                      activeColor: t.anaVurgu,
                      onChanged: (v) => setState(() => _kalinlik = v),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CizimCizici extends CustomPainter {
  const _CizimCizici(this.darbeler);

  final List<_FircaDarbesi> darbeler;

  @override
  void paint(Canvas canvas, Size size) {
    for (final darbe in darbeler) {
      final boya = Paint()
        ..color = darbe.renk
        ..strokeWidth = darbe.kalinlik
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      for (var i = 0; i < darbe.noktalar.length - 1; i++) {
        canvas.drawLine(darbe.noktalar[i], darbe.noktalar[i + 1], boya);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CizimCizici oldDelegate) => true;
}
