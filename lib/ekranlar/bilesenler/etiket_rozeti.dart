import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Kural 4 (%12 dolgu + %28 kenarlık + tam doygunluklu metin) standardında
/// Kişi Etiketi (Member Tag), `#etiket`, Streak ve WCAG doğrulama rozeti.
class EtiketRozeti extends StatelessWidget {
  /// [EtiketRozeti] oluşturur.
  const EtiketRozeti({
    required this.metin,
    this.renk,
    this.ikon,
    this.kucukMu = false,
    super.key,
  });

  /// Rozet üzerindeki kısa Türkçe metin.
  final String metin;

  /// Vurgu rengi (verilmezse `tokenlar.ikincilVurgu`).
  final Color? renk;

  /// Opsiyonel Lucide vektör ikonu.
  final IconData? ikon;

  /// Mesaj içi kompakt rozet boyutu.
  final bool kucukMu;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final vurgu = renk ?? t.ikincilVurgu;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: kucukMu ? 7 : 10,
        vertical: kucukMu ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: vurgu.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: vurgu.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: kucukMu ? 11 : 13, color: vurgu),
            const SizedBox(width: 4),
          ],
          Text(
            metin,
            style: TextStyle(
              color: vurgu,
              fontSize: kucukMu ? 11 : 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Dairesel kullanıcı/oda avatarı (`fotoUrl` varsa önbellekli ağ görseli,
/// yoksa baş harfler) + isteğe bağlı çevrimiçi yeşil nokta.
class AvatarBileseni extends StatelessWidget {
  /// [AvatarBileseni] oluşturur.
  const AvatarBileseni({
    required this.ad,
    this.fotoUrl,
    this.yaricap = 22,
    this.cevrimiciMi = false,
    super.key,
  });

  /// Baş harfleri üretmek için ad.
  final String ad;

  /// Varsa Supabase `avatars` kovasından Public URL.
  final String? fotoUrl;

  /// Avatar yarıçapı.
  final double yaricap;

  /// Çevrimiçi yeşil nokta gösterilsin mi.
  final bool cevrimiciMi;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final parcalar = ad.trim().split(RegExp(r'\s+'));
    final basHarfler = parcalar.length >= 2
        ? '${parcalar.first[0]}${parcalar[1][0]}'.toUpperCase()
        : (ad.isNotEmpty
            ? ad.substring(0, ad.length >= 2 ? 2 : 1).toUpperCase()
            : '?');
    final gecerliFoto =
        fotoUrl != null && fotoUrl!.trim().startsWith('http');

    final varsayilanBasHarf = Text(
      basHarfler,
      style: TextStyle(
        color: t.anaMetin,
        fontWeight: FontWeight.w700,
        fontSize: yaricap * 0.58,
      ),
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: yaricap,
          backgroundColor: t.anaVurgu.withValues(alpha: 0.18),
          child: gecerliFoto
              ? ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: fotoUrl!,
                    width: yaricap * 2,
                    height: yaricap * 2,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => Center(child: varsayilanBasHarf),
                    errorWidget: (_, _, _) => Center(child: varsayilanBasHarf),
                  ),
                )
              : varsayilanBasHarf,
        ),
        if (cevrimiciMi)
          Positioned(
            right: -1,
            bottom: -1,
            child: Container(
              width: yaricap * 0.52,
              height: yaricap * 0.52,
              decoration: BoxDecoration(
                color: const Color(0xFF34D399),
                shape: BoxShape.circle,
                border: Border.all(color: t.zemin, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
