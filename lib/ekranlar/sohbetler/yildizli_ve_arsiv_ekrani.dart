import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 7 — Yıldızlı Mesajlar veya Arşivlenmiş Sohbetler Ekranı.
class YildizliVeArsivEkrani extends ConsumerWidget {
  /// [YildizliVeArsivEkrani] oluşturur.
  const YildizliVeArsivEkrani({required this.arsivModu, super.key});

  /// `true` ise Arşivlenmiş Sohbetler, `false` ise Yıldızlı Mesajlar açılır.
  final bool arsivModu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          arsivModu ? 'Arşivlenmiş Sohbetler' : 'Yıldızlı Mesajlar',
          style: const TextStyle(fontSize: 16),
        ),
      ),
      govde: arsivModu ? _arsivListesi(ref, t) : _yildizliBosGorunum(t),
    );
  }

  Widget _arsivListesi(WidgetRef ref, UygulamaRenkTokenlari t) {
    return StreamBuilder<List<OdaModeli>>(
      stream: ref.watch(odaDeposuProvider).odalariIzle(arsivli: true),
      builder: (context, anlik) {
        final liste = anlik.data ?? const [];
        if (liste.isEmpty) {
          return Center(
            child: CamKart(
              cocuk: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.archive, size: 32, color: t.ikincilMetin),
                  const SizedBox(height: 10),
                  Text(
                    'Arşivlenmiş sohbet bulunmuyor',
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(14),
          itemCount: liste.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final oda = liste[i];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => context.push(UygulamaRotalari.oda(oda.id)),
              child: CamKart(
                cocuk: Row(
                  children: [
                    AvatarBileseni(ad: oda.ad, yaricap: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        oda.ad,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      LucideIcons.chevronRight,
                      size: 18,
                      color: t.ikincilMetin,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _yildizliBosGorunum(UygulamaRenkTokenlari t) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: CamKart(
          cocuk: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.star, size: 34, color: t.rozetVurgu),
              const SizedBox(height: 12),
              Text(
                'Yıldızlı Mesajların Burada Toplanır',
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Sohbet içinde herhangi bir mesaja uzun basıp Yıldızla seçtiğinde hızlı erişim için burada listelenir.',
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
