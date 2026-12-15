import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Instagram / iMessage tarzı gerçek etkileşimli mesaj efektleri sarıcısı:
/// - **Hediye (`hediye`):** Kurdeleli hediye kutusu görünür, dokununca animasyonla açılır.
/// - **Konfeti (`konfeti`):** Mesajın üstünde renkli konfeti parçacıkları patlar (tekrar dokununca yeniden patlar).
/// - **Fısıltı (`fisilti`):** Küçük ve soluk görünür, dokununca büyüyüp netleşir.
/// - **Vurgu (`vurgu`):** Güçlü sallanma / büyüme animasyonuyla vurgulanır.
class MesajEfektSarici extends StatefulWidget {
  /// [MesajEfektSarici] oluşturur.
  const MesajEfektSarici({
    required this.efekt,
    required this.metinRengi,
    required this.cocuk,
    super.key,
  });

  final MesajEfekti efekt;
  final Color metinRengi;
  final Widget cocuk;

  @override
  State<MesajEfektSarici> createState() => _MesajEfektSariciState();
}

class _MesajEfektSariciState extends State<MesajEfektSarici>
    with SingleTickerProviderStateMixin {
  late final AnimationController _denetleyici;
  bool _hediyeAcildi = false;
  bool _fisiltiAcildi = false;

  @override
  void initState() {
    super.initState();
    _denetleyici = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: widget.efekt == MesajEfekti.konfeti ? 1400 : 650,
      ),
    );
    if (widget.efekt == MesajEfekti.konfeti ||
        widget.efekt == MesajEfekti.vurgu) {
      _denetleyici.forward();
    }
  }

  @override
  void dispose() {
    _denetleyici.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    return switch (widget.efekt) {
      MesajEfekti.yok => widget.cocuk,
      MesajEfekti.hediye => _hediyeKutusu(t),
      MesajEfekti.konfeti => _konfetiEfekti(),
      MesajEfekti.fisilti => _fisiltiEfekti(),
      MesajEfekti.vurgu => _vurguEfekti(),
    };
  }

  /// Instagram tarzı kurdeleli hediye paketi: dokununca açılır + hafif titreşim.
  Widget _hediyeKutusu(UygulamaRenkTokenlari t) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 420),
      transitionBuilder: (child, anim) => ScaleTransition(
        scale: CurvedAnimation(parent: anim, curve: Curves.elasticOut),
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: _hediyeAcildi
          ? KeyedSubtree(key: const ValueKey('acik'), child: widget.cocuk)
          : GestureDetector(
              key: const ValueKey('kapali'),
              onTap: () {
                HapticFeedback.mediumImpact();
                setState(() => _hediyeAcildi = true);
                _denetleyici.forward(from: 0);
              },
              child: Container(
                width: 210,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      t.rozetVurgu.withValues(alpha: 0.92),
                      t.anaVurgu.withValues(alpha: 0.92),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Yatay ve dikey kurdele şeritleri
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          height: 12,
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          width: 12,
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.gift,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Hediye Mesaj',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Açmak için dokun',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  /// Konfeti parçacık patlaması — dokununca tekrar oynar.
  Widget _konfetiEfekti() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        _denetleyici.forward(from: 0);
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          widget.cocuk,
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _denetleyici,
                builder: (_, _) => CustomPaint(
                  painter: _KonfetiCizici(_denetleyici.value),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Fısıltı — küçük & soluk başlar, dokununca büyür.
  Widget _fisiltiEfekti() {
    return GestureDetector(
      onTap: () => setState(() => _fisiltiAcildi = !_fisiltiAcildi),
      child: AnimatedScale(
        scale: _fisiltiAcildi ? 1.0 : 0.82,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutBack,
        child: AnimatedOpacity(
          opacity: _fisiltiAcildi ? 1.0 : 0.58,
          duration: const Duration(milliseconds: 280),
          child: widget.cocuk,
        ),
      ),
    );
  }

  /// Vurgu (Shout) — açılışta güçlü titreşim ve büyüme animasyonu.
  Widget _vurguEfekti() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        _denetleyici.forward(from: 0);
      },
      child: AnimatedBuilder(
        animation: _denetleyici,
        builder: (_, child) {
          final v = _denetleyici.value;
          final sarsinti = math.sin(v * math.pi * 6) * (1 - v) * 4.0;
          final olcek = 1.0 + math.sin(v * math.pi) * 0.12;
          return Transform.translate(
            offset: Offset(sarsinti, 0),
            child: Transform.scale(scale: olcek, child: child),
          );
        },
        child: DefaultTextStyle.merge(
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          child: widget.cocuk,
        ),
      ),
    );
  }
}

class _KonfetiCizici extends CustomPainter {
  const _KonfetiCizici(this.ilerleme);

  final double ilerleme;

  static const _renkler = [
    Color(0xFFF59E0B),
    Color(0xFF10B981),
    Color(0xFF38BDF8),
    Color(0xFFEF4444),
    Color(0xFFA855F7),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (ilerleme <= 0 || ilerleme >= 1) return;
    final merkez = Offset(size.width / 2, size.height / 2);
    final alfa = (1.0 - ilerleme).clamp(0.0, 1.0);

    for (var i = 0; i < 18; i++) {
      final aci = (i / 18) * math.pi * 2;
      final mesafe = (24 + (i % 3) * 16) * Curves.easeOut.transform(ilerleme);
      final yercekimi = ilerleme * ilerleme * 22;
      final konum = Offset(
        merkez.dx + math.cos(aci) * mesafe,
        merkez.dy + math.sin(aci) * mesafe + yercekimi,
      );
      final boya = Paint()
        ..color = _renkler[i % _renkler.length].withValues(alpha: alfa);
      canvas.drawCircle(konum, 3.2, boya);
    }
  }

  @override
  bool shouldRepaint(covariant _KonfetiCizici oldDelegate) =>
      oldDelegate.ilerleme != ilerleme;
}
