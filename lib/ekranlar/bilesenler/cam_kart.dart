import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Light/Dark modda keskin 1px kenarlıklı mat yüzey, Forma Desenli Takım
/// modlarında ise yarı saydam buzlu cam (`BackdropFilter`) kart çizer.
///
/// Kural 3: Sıfır sabit renk — tüm renkler `context.tokenlar` üzerinden okunur.
class CamKart extends StatelessWidget {
  /// [CamKart] oluşturur.
  const CamKart({
    required this.cocuk,
    this.icBosluk = const EdgeInsets.all(16),
    this.koseYaricapi = 14,
    this.arkaPlanRengi,
    this.kenarlikRengi,
    super.key,
  });

  /// Kartın iç bileşeni.
  final Widget cocuk;

  /// Kart içi dolgu boşluğu.
  final EdgeInsetsGeometry icBosluk;

  /// Köşe yuvarlaklığı (varsayılan `14px`).
  final double koseYaricapi;

  /// İsteğe bağlı özel arka plan tokenı (verilmezse `tokenlar.yuzey`).
  final Color? arkaPlanRengi;

  /// İsteğe bağlı özel kenarlık tokenı (verilmezse `tokenlar.inceKenarlik`).
  final Color? kenarlikRengi;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final yuzey = arkaPlanRengi ?? t.yuzey;
    final kenarlik = kenarlikRengi ?? t.inceKenarlik;
    final radius = BorderRadius.circular(koseYaricapi);

    final kutu = Container(
      padding: icBosluk,
      decoration: BoxDecoration(
        color: yuzey,
        borderRadius: radius,
        border: Border.all(color: kenarlik),
      ),
      child: cocuk,
    );

    if (!t.camModuMu) return kutu;

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: kutu,
      ),
    );
  }
}
