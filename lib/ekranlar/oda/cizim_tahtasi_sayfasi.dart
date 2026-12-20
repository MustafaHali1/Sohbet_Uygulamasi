import 'dart:io';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Instagram tarzı fırça türleri.
enum FircaTuru { normal, neon, fosforlu, silgi }

class _FircaDarbesi {
  _FircaDarbesi({
    required this.noktalar,
    required this.renk,
    required this.kalinlik,
    required this.tur,
  });

  final List<Offset> noktalar;
  final Color renk;
  final double kalinlik;
  final FircaTuru tur;
}

/// M5 — Instagram Story / DM Tarzı Tam Ekran Çizim Tahtası.
class CizimTahtasiSayfasi extends StatefulWidget {
  /// [CizimTahtasiSayfasi] oluşturur.
  const CizimTahtasiSayfasi({super.key});

  /// Çizim tahtasını tam ekran açar ve kaydedilen PNG dosya yolunu döner.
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

  FircaTuru _aktifTur = FircaTuru.neon;
  Color _aktifRenk = const Color(0xFF34D399);
  double _kalinlik = 6.0;
  bool _seffafZemin = true;
  bool _beyazZemin = false;
  String? _arkaPlanFotoYolu;
  bool _kaydediyor = false;

  static const _palet = [
    Color(0xFFFFFFFF),
    Color(0xFF0F172A),
    Color(0xFF34D399),
    Color(0xFF38BDF8),
    Color(0xFF6366F1),
    Color(0xFFEC4899),
    Color(0xFFEF4444),
    Color(0xFFF59E0B),
    Color(0xFFFACC15),
  ];

  Future<void> _fotoSec() async {
    final secim = await FilePicker.platform.pickFiles(type: FileType.image);
    final yol = secim?.files.firstOrNull?.path;
    if (yol != null && mounted) {
      setState(() => _arkaPlanFotoYolu = yol);
    }
  }

  Future<void> _pngOlarakGonder() async {
    if ((_darbeler.isEmpty && _arkaPlanFotoYolu == null) || _kaydediyor) {
      return;
    }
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
      final seffafMi = _seffafZemin && _arkaPlanFotoYolu == null;
      if (mounted) {
        Navigator.of(context).pop('${seffafMi ? 'SEFFAF|' : ''}$dosyaYolu');
      }
    } finally {
      if (mounted) setState(() => _kaydediyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final zemin = _seffafZemin && _arkaPlanFotoYolu == null
        ? Colors.transparent
        : (_beyazZemin ? const Color(0xFFF8FAFC) : const Color(0xFF090D16));
    final bosMu = _darbeler.isEmpty && _arkaPlanFotoYolu == null;

    return Scaffold(
      backgroundColor: const Color(0xFF05070B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF05070B),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.x, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _fircaButonu(FircaTuru.normal, LucideIcons.pen, context.metinler.brushPen, t),
            _fircaButonu(FircaTuru.neon, LucideIcons.sparkles, context.metinler.brushNeon, t),
            _fircaButonu(FircaTuru.fosforlu, LucideIcons.highlighter, context.metinler.brushHighlighter, t),
            _fircaButonu(FircaTuru.silgi, LucideIcons.eraser, context.metinler.brushEraser, t),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.undo2, size: 20),
            tooltip: context.metinler.undoTooltip,
            onPressed: _darbeler.isEmpty
                ? null
                : () => setState(() => _darbeler.removeLast()),
          ),
          IconButton(
            icon: const Icon(LucideIcons.image, size: 20),
            tooltip: context.metinler.drawOnPhotoTooltip,
            onPressed: _fotoSec,
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 82),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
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
                            tur: _aktifTur,
                          ),
                        );
                      });
                    },
                    onPanUpdate: (d) {
                      setState(() {
                        _darbeler.last.noktalar.add(d.localPosition);
                      });
                    },
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColoredBox(color: zemin),
                        if (_arkaPlanFotoYolu != null &&
                            File(_arkaPlanFotoYolu!).existsSync())
                          Image.file(
                            File(_arkaPlanFotoYolu!),
                            fit: BoxFit.cover,
                          ),
                        CustomPaint(
                          painter: _InstagramCizimCizici(_darbeler, zemin),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Sol kenar dikey kalınlık çubuğu (Instagram Story tarzı)
          Positioned(
            left: 12,
            top: 90,
            bottom: 150,
            child: RotatedBox(
              quarterTurns: 3,
              child: SizedBox(
                width: 190,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 8),
                  ),
                  child: Slider(
                    value: _kalinlik,
                    min: 2,
                    max: 24,
                    activeColor: _aktifRenk,
                    inactiveColor: Colors.white24,
                    onChanged: (v) => setState(() => _kalinlik = v),
                  ),
                ),
              ),
            ),
          ),
          // Alt renk paleti + Zemin + Gönder butonu
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                color: const Color(0xFF05070B),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: context.metinler.changeBgTooltip,
                      icon: Icon(
                        _seffafZemin
                            ? LucideIcons.sparkles
                            : (_beyazZemin ? LucideIcons.moon : LucideIcons.sun),
                        color: Colors.white70,
                        size: 20,
                      ),
                      onPressed: () => setState(() {
                        if (_seffafZemin) {
                          _seffafZemin = false;
                          _beyazZemin = false;
                        } else if (!_beyazZemin) {
                          _beyazZemin = true;
                        } else {
                          _seffafZemin = true;
                          _beyazZemin = false;
                        }
                      }),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _palet.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) {
                            final r = _palet[i];
                            final secili =
                                _aktifRenk == r && _aktifTur != FircaTuru.silgi;
                            return GestureDetector(
                              onTap: () => setState(() {
                                _aktifRenk = r;
                                if (_aktifTur == FircaTuru.silgi) {
                                  _aktifTur = FircaTuru.normal;
                                }
                              }),
                              child: Container(
                                width: secili ? 32 : 26,
                                height: secili ? 32 : 26,
                                decoration: BoxDecoration(
                                  color: r,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        secili ? Colors.white : Colors.white24,
                                    width: secili ? 3 : 1,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: t.anaVurgu,
                        foregroundColor: t.vurguUstuMetin,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: bosMu || _kaydediyor ? null : _pngOlarakGonder,
                      icon: const Icon(LucideIcons.send, size: 15),
                      label: Text(_kaydediyor ? '...' : context.metinler.sendBtn),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fircaButonu(
    FircaTuru tur,
    IconData ikon,
    String ipucu,
    UygulamaRenkTokenlari t,
  ) {
    final secili = _aktifTur == tur;
    return IconButton(
      tooltip: ipucu,
      onPressed: () => setState(() => _aktifTur = tur),
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: secili ? t.anaVurgu : Colors.white12,
          shape: BoxShape.circle,
        ),
        child: Icon(ikon, size: 17, color: Colors.white),
      ),
    );
  }
}

class _InstagramCizimCizici extends CustomPainter {
  const _InstagramCizimCizici(this.darbeler, this.zeminRengi);

  final List<_FircaDarbesi> darbeler;
  final Color zeminRengi;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    for (final d in darbeler) {
      if (d.noktalar.isEmpty) continue;
      final yol = Path()..moveTo(d.noktalar.first.dx, d.noktalar.first.dy);
      if (d.noktalar.length == 1) {
        yol.lineTo(d.noktalar.first.dx + 0.1, d.noktalar.first.dy + 0.1);
      } else {
        for (var i = 1; i < d.noktalar.length - 1; i++) {
          final p0 = d.noktalar[i];
          final p1 = d.noktalar[i + 1];
          final orta = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
          yol.quadraticBezierTo(p0.dx, p0.dy, orta.dx, orta.dy);
        }
        yol.lineTo(d.noktalar.last.dx, d.noktalar.last.dy);
      }

      if (d.tur == FircaTuru.neon) {
        final hale = Paint()
          ..color = d.renk.withValues(alpha: 0.82)
          ..strokeWidth = d.kalinlik * 2.2
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);
        final cekirdek = Paint()
          ..color = Colors.white
          ..strokeWidth = (d.kalinlik * 0.55).clamp(1.5, 8.0)
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;
        canvas.drawPath(yol, hale);
        canvas.drawPath(yol, cekirdek);
      } else if (d.tur == FircaTuru.silgi) {
        final silgiBoya = Paint()
          ..blendMode = BlendMode.clear
          ..strokeWidth = d.kalinlik * 1.8
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;
        canvas.drawPath(yol, silgiBoya);
      } else {
        final boya = Paint()
          ..color = d.tur == FircaTuru.fosforlu
              ? d.renk.withValues(alpha: 0.38)
              : d.renk
          ..strokeWidth = d.tur == FircaTuru.fosforlu
              ? d.kalinlik * 2.2
              : d.kalinlik
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;
        canvas.drawPath(yol, boya);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _InstagramCizimCizici oldDelegate) => true;
}
