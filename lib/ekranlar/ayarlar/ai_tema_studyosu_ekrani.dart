import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Özel Tam Ekran — AI Tema Stüdyosu (`/settings/ai-theme`).
///
/// Gemini Edge Function'ından (`generate-ai-theme`) gelen 10 HEX kodunu
/// otomatik WCAG 2.1 [KontrastKoruyucu] süzgeciyle anında uygular.
class AiTemaStudyosuEkrani extends ConsumerStatefulWidget {
  /// [AiTemaStudyosuEkrani] oluşturur.
  const AiTemaStudyosuEkrani({super.key});

  @override
  ConsumerState<AiTemaStudyosuEkrani> createState() =>
      _AiTemaStudyosuEkraniState();
}

class _AiTemaStudyosuEkraniState extends ConsumerState<AiTemaStudyosuEkrani> {
  final _istek = TextEditingController();
  bool _yukleniyor = false;
  String? _hata;

  static const _hazirFikirler = [
    'Kareli Barcelona forması',
    'Gece ışıklı çam ağacı ormanı fotoğrafı',
    'Messi stadyum gecesi',
    'Çapraz çizgili siberpunk neon',
  ];

  Future<void> _galeridenFotoSec() async {
    final secim = await FilePicker.platform.pickFiles(type: FileType.image);
    final yol = secim?.files.firstOrNull?.path;
    if (yol == null || !mounted) return;
    ref.read(temaDenetleyiciProvider.notifier).galeridenArkaPlanUygula(yol);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Seçtiğin fotoğraf uygulama arka planı olarak uygulandı.'),
      ),
    );
  }

  @override
  void dispose() {
    _istek.dispose();
    super.dispose();
  }

  Future<void> _temaUret() async {
    setState(() {
      _yukleniyor = true;
      _hata = null;
    });

    final sonuc = await ref
        .read(ayarlarVeAiTemaDeposuProvider)
        .aiTemaUret(_istek.text);
    if (!mounted) return;
    setState(() => _yukleniyor = false);

    switch (sonuc) {
      case Basarili<Map<String, dynamic>>(:final veri):
        ref
            .read(temaDenetleyiciProvider.notifier)
            .aiTemasiUygula(veri, ad: _istek.text.trim());
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('AI teması WCAG doğrulamasıyla uygulandı.'),
          ),
        );
      case Basarisiz<Map<String, dynamic>>(:final hata):
        setState(() => _hata = hata.kullaniciMesaji);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('AI Tema Stüdyosu', style: TextStyle(fontSize: 16)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Center(
              child: EtiketRozeti(
                metin: 'WCAG Korumalı',
                renk: Color(0xFF34D399),
                ikon: LucideIcons.shieldCheck,
                kucukMu: true,
              ),
            ),
          ),
        ],
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CamKart(
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Canlı Sohbet Önizlemesi',
                  style: TextStyle(
                    color: t.ikincilMetin,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: t.gelenBalon,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'Bu yeni tema çok şık duruyor!',
                      style: TextStyle(color: t.anaMetin, fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: t.gidenBalon,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '5 saniyede AI ile ürettim.',
                      style: TextStyle(color: t.gidenBalonMetin, fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CamKart(
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Temanı Tarif Et',
                  style: TextStyle(
                    color: t.anaMetin,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                TemaMetinAlani(
                  denetleyici: _istek,
                  ipucu: 'Örn: Liverpool çubuklu, göz yormayan gece teması',
                  solIkon: LucideIcons.sparkles,
                  enCokSatir: 3,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final fikir in _hazirFikirler)
                      ActionChip(
                        backgroundColor: t.zemin,
                        side: BorderSide(color: t.inceKenarlik),
                        label: Text(
                          fikir,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                        ),
                        onPressed: () => _istek.text = fikir,
                      ),
                  ],
                ),
                if (_hata != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _hata!,
                    style: const TextStyle(
                      color: Color(0xFFF87171),
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                AnaButon(
                  etiket: 'AI ile Tema Üret ve Uygula',
                  ikon: LucideIcons.wandSparkles,
                  yukleniyorMu: _yukleniyor,
                  tiklandiginda: _temaUret,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _galeridenFotoSec,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: t.anaMetin,
                      side: BorderSide(color: t.inceKenarlik),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Icon(LucideIcons.image, size: 18, color: t.anaVurgu),
                    label: const Text('Galeriden Fotoğraf Arka Planı Seç'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
