import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/forma_desen_cizici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Uygulamanın tüm ekranlarını saran tek kaynak iskelet bileşeni.
///
/// Öncelik Kuralı (Bölüm 8.2):
/// - Sohbet ekranında paylaşımlı bir [ortakOdaArkaPlan] varsa yalnızca o
///   sohbetin arkasında tüm üyelerin gördüğü arka plan gösterilir.
/// - Diğer tüm sayfalarda (veya ortak arka plan yoksa) kullanıcının kendi
///   seçtiği kişisel tema (Light / Dark / AMOLED / Forma Deseni) çizilir.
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
}
