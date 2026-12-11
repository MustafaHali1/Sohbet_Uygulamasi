import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hazir_temalar.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 15 — 3 Kategorili Tema Seçici (Aydınlık / Karanlık / 6 Forma Takım Modu).
class TemaStudyosuEkrani extends ConsumerWidget {
  /// [TemaStudyosuEkrani] oluşturur.
  const TemaStudyosuEkrani({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokenlar;
    final aktif = ref.watch(temaDenetleyiciProvider);
    final standartlar = [
      HazirTemalar.aydinlik,
      HazirTemalar.karanlik,
      HazirTemalar.amoled,
    ];
    final takimlar = [
      HazirTemalar.barcelona,
      HazirTemalar.galatasaray,
      HazirTemalar.fenerbahce,
      HazirTemalar.besiktas,
      HazirTemalar.trabzonspor,
      HazirTemalar.realMadrid,
    ];

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Görünüm ve Forma Modları', style: TextStyle(fontSize: 16)),
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _baslik(t, 'Standart Modlar'),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final tema in standartlar)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _temaKarti(
                      context,
                      ref,
                      tema: tema,
                      seciliMi: aktif.kimlik == tema.kimlik,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          _baslik(t, 'Forma Desenli Takım Modları'),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: takimlar.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.1,
            ),
            itemBuilder: (_, i) {
              final tema = takimlar[i];
              return _temaKarti(
                context,
                ref,
                tema: tema,
                seciliMi: aktif.kimlik == tema.kimlik,
              );
            },
          ),
          const SizedBox(height: 20),
          CamKart(
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(LucideIcons.sparkles, color: t.rozetVurgu, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Kendi Takımını AI ile Üret',
                      style: TextStyle(
                        color: t.anaMetin,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Dünyadaki herhangi bir takım veya stil için WCAG kontrast korumalı özel tema oluştur.',
                  style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                ),
                const SizedBox(height: 12),
                AnaButon(
                  etiket: 'AI Tema Stüdyosunu Aç',
                  ikon: LucideIcons.wandSparkles,
                  tiklandiginda: () => context.push('/settings/ai-theme'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Seçtiğin tema yalnızca senin cihazında tüm sayfalarda görünür.',
            textAlign: TextAlign.center,
            style: TextStyle(color: t.ikincilMetin, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _baslik(UygulamaRenkTokenlari t, String metin) {
    return Text(
      metin,
      style: TextStyle(
        color: t.anaMetin,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _temaKarti(
    BuildContext context,
    WidgetRef ref, {
    required UygulamaRenkTokenlari tema,
    required bool seciliMi,
  }) {
    final t = context.tokenlar;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () =>
          ref.read(temaDenetleyiciProvider.notifier).hazirTemaSec(tema.kimlik),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: t.yuzey,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: seciliMi ? t.anaVurgu : t.inceKenarlik,
            width: seciliMi ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tema.formaBirinciRenk ?? tema.gidenBalon,
                border: Border.all(
                  color: tema.formaIkinciRenk ?? tema.anaVurgu,
                  width: 3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                tema.ad,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
