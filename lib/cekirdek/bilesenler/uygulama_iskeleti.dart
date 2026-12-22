import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/forma_desen_cizici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hareket_sistemi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Uygulamanın tüm ekranlarını saran tek kaynak iskelet bileşeni.
///
/// Öncelik Kuralı (Bölüm 8.2):
/// - Sohbet ekranında paylaşımlı bir [ortakOdaArkaPlan] varsa yalnızca o
///   sohbetin arkasında tüm üyelerin gördüğü arka plan gösterilir.
/// - Kullanıcının kişisel temasında AI/galeri fotoğrafı (`arkaPlanGorselUrl`)
///   varsa okunabilir karartma filtresiyle tam ekran arka plan olarak çizilir.
/// - Aksi halde kullanıcının seçtiği kişisel tema (Light / Dark / AMOLED /
///   Forma Deseni) çizilir ve tema değişimlerinde 280ms yumuşak geçiş yapar.
class UygulamaIskeleti extends StatelessWidget {
  /// [UygulamaIskeleti] oluşturur.
  const UygulamaIskeleti({
    required this.govde,
    this.ustBar,
    this.altBar,
    this.yuzenButon,
    this.ortakOdaArkaPlan,
    this.ortamIsigiGoster = false,
    super.key,
  });

  /// Sayfanın ana içeriği.
  final Widget govde;

  /// Opsiyonel üst çubuk.
  final PreferredSizeWidget? ustBar;

  /// Opsiyonel alt gezinme veya mesaj giriş çubuğu.
  final Widget? altBar;

  /// Opsiyonel yüzen aksiyon butonu.
  final Widget? yuzenButon;

  /// Yalnızca sohbet ekranında paylaşımlı oda duvar kağıdı varsa verilir.
  final Widget? ortakOdaArkaPlan;

  /// AI Tema Stüdyosu, Biyometrik Kilit ve Keşfet ekranlarında üst kenarda
  /// %6-%8 opaklıklı nefes alan yeşil ortam ışığı gösterir.
  final bool ortamIsigiGoster;

  @override
  Widget build(BuildContext context) {
    final tokenlar = context.tokenlar;
    final gorsel = tokenlar.arkaPlanGorselUrl;

    return Scaffold(
      backgroundColor: tokenlar.zemin,
      appBar: ustBar,
      bottomNavigationBar: altBar,
      floatingActionButton: yuzenButon,
      body: AnimatedContainer(
        duration: DirectHareket.sure(context, DirectHareket.themeFade),
        curve: Curves.easeInOut,
        color: tokenlar.zemin,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (ortakOdaArkaPlan != null)
              ortakOdaArkaPlan!
            else if (gorsel != null && gorsel.isNotEmpty)
              _arkaPlanGorseli(gorsel, tokenlar)
            else
              RepaintBoundary(
                child: CustomPaint(
                  painter: FormaDesenCizici(tokenlar: tokenlar),
                  size: Size.infinite,
                ),
              ),
            if (ortamIsigiGoster &&
                tokenlar.desenTipi == FormaDesenTipi.duz &&
                (gorsel == null || gorsel.isEmpty))
              const _OrtamIsigiKatmani(),
            govde,
          ],
        ),
      ),
    );
  }

  Widget _arkaPlanGorseli(String yol, UygulamaRenkTokenlari tokenlar) {
    final yedek = RepaintBoundary(
      child: CustomPaint(
        painter: FormaDesenCizici(tokenlar: tokenlar),
        size: Size.infinite,
      ),
    );

    final resim = yol.startsWith('http')
        ? CachedNetworkImage(
            imageUrl: yol,
            fit: BoxFit.cover,
            placeholder: (_, __) => yedek,
            errorWidget: (_, __, ___) => yedek,
          )
        : (File(yol).existsSync()
            ? Image.file(File(yol), fit: BoxFit.cover)
            : yedek);

    return Stack(
      fit: StackFit.expand,
      children: [
        resim,
        const ColoredBox(color: Color.fromRGBO(6, 9, 16, 0.44)),
      ],
    );
  }
}

class _OrtamIsigiKatmani extends StatefulWidget {
  const _OrtamIsigiKatmani();

  @override
  State<_OrtamIsigiKatmani> createState() => _OrtamIsigiKatmaniState();
}

class _OrtamIsigiKatmaniState extends State<_OrtamIsigiKatmani>
    with SingleTickerProviderStateMixin {
  late final AnimationController _denetleyici;

  @override
  void initState() {
    super.initState();
    _denetleyici = AnimationController(
      vsync: this,
      duration: DirectHareket.ambient,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (DirectHareket.hareketAzaltildiMi(context)) {
      _denetleyici.stop();
      _denetleyici.value = 0.5;
    } else if (!_denetleyici.isAnimating) {
      _denetleyici.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _denetleyici.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _denetleyici,
        builder: (context, _) {
          final alpha = 0.055 + (_denetleyici.value * 0.03);
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -1.05),
                radius: 1.15,
                colors: [
                  const Color(0xFF13854E).withValues(alpha: alpha),
                  Colors.transparent,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
