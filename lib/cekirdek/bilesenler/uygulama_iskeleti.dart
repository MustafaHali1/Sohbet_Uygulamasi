import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/forma_desen_cizici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Uygulamanın tüm ekranlarını saran tek kaynak iskelet bileşeni.
///
/// Öncelik Kuralı (Bölüm 8.2):
/// - Sohbet ekranında paylaşımlı bir [ortakOdaArkaPlan] varsa yalnızca o
///   sohbetin arkasında tüm üyelerin gördüğü arka plan gösterilir.
/// - Kullanıcının kişisel temasında AI/galeri fotoğrafı (`arkaPlanGorselUrl`)
///   varsa okunabilir karartma filtresiyle tam ekran arka plan olarak çizilir.
/// - Aksi halde kullanıcının seçtiği kişisel tema (Light / Dark / AMOLED /
///   Forma Deseni) çizilir.
class UygulamaIskeleti extends StatelessWidget {
  /// [UygulamaIskeleti] oluşturur.
  const UygulamaIskeleti({
    required this.govde,
    this.ustBar,
    this.altBar,
    this.yuzenButon,
    this.ortakOdaArkaPlan,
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

  @override
  Widget build(BuildContext context) {
    final tokenlar = context.tokenlar;
    final gorsel = tokenlar.arkaPlanGorselUrl;

    return Scaffold(
      backgroundColor: tokenlar.zemin,
      appBar: ustBar,
      bottomNavigationBar: altBar,
      floatingActionButton: yuzenButon,
      body: Stack(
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
          govde,
        ],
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
