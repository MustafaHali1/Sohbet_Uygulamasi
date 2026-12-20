import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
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
  String _kaynakModu = 'auto';
  String? _sonKaynak;

  static List<String> _hazirFikirler(BuildContext context) {
    final m = context.metinler;
    return [
      m.aiPromptSample1,
      m.aiPromptSample2,
      m.aiPromptSample3,
      m.aiPromptSample4,
    ];
  }

  Future<void> _galeridenFotoSec() async {
    final secim = await FilePicker.platform.pickFiles(type: FileType.image);
    final yol = secim?.files.firstOrNull?.path;
    if (yol == null || !mounted) return;
    ref.read(temaDenetleyiciProvider.notifier).galeridenArkaPlanUygula(yol);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.metinler.photoBgApplied),
      ),
    );
  }

  @override
  void dispose() {
    _istek.dispose();
    super.dispose();
  }

  Future<void> _temaUret() async {
    final m = context.metinler;
    setState(() {
      _yukleniyor = true;
      _hata = null;
    });

    final sonuc = await ref
        .read(ayarlarVeAiTemaDeposuProvider)
        .aiTemaUret(_istek.text, kaynakModu: _kaynakModu);
    if (!mounted) return;
    setState(() => _yukleniyor = false);

    switch (sonuc) {
      case Basarili<Map<String, dynamic>>(:final veri):
        final kaynak = veri['wallpaper_source'] as String?;
        setState(() => _sonKaynak = kaynak);
        ref
            .read(temaDenetleyiciProvider.notifier)
            .aiTemasiUygula(veri, ad: _istek.text.trim());
        final bilgiMetni = kaynak == 'web'
            ? '${m.aiThemeApplied} • ${m.aiBadgeWebFound}'
            : kaynak == 'ai'
                ? '${m.aiThemeApplied} • ${m.aiBadgeAiGenerated}'
                : m.aiThemeApplied;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(bilgiMetni)),
        );
      case Basarisiz<Map<String, dynamic>>(:final hata):
        setState(() => _hata = hata.kullaniciMesaji);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(m.aiThemeStudio, style: const TextStyle(fontSize: 16)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: EtiketRozeti(
                metin: m.wcagProtected,
                renk: t.cevrimiciYesil,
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
                  m.liveChatPreview,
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
                      m.previewMsgIncoming,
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
                      m.previewMsgOutgoing,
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
                  m.describeTheme,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                TemaMetinAlani(
                  denetleyici: _istek,
                  ipucu: m.describeThemeHint,
                  solIkon: LucideIcons.sparkles,
                  enCokSatir: 3,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final fikir in _hazirFikirler(context))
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
                const SizedBox(height: 12),
                Text(
                  m.aiSourceLabel,
                  style: TextStyle(
                    color: t.ikincilMetin,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final (kod, etiket, ikon) in [
                      ('auto', m.aiSourceAuto, LucideIcons.sparkles),
                      ('web', m.aiSourceWeb, LucideIcons.globe),
                      ('ai', m.aiSourceAi, LucideIcons.wandSparkles),
                    ])
                      ChoiceChip(
                        avatar: Icon(
                          ikon,
                          size: 14,
                          color: _kaynakModu == kod
                              ? t.vurguUstuMetin
                              : t.anaVurgu,
                        ),
                        label: Text(etiket),
                        selected: _kaynakModu == kod,
                        selectedColor: t.anaVurgu,
                        backgroundColor: t.zemin,
                        labelStyle: TextStyle(
                          color: _kaynakModu == kod
                              ? t.vurguUstuMetin
                              : t.anaMetin,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) => setState(() => _kaynakModu = kod),
                      ),
                  ],
                ),
                if (_sonKaynak == 'web' || _sonKaynak == 'ai') ...[
                  const SizedBox(height: 10),
                  EtiketRozeti(
                    metin: _sonKaynak == 'web'
                        ? m.aiBadgeWebFound
                        : m.aiBadgeAiGenerated,
                    renk: _sonKaynak == 'web' ? t.ikincilVurgu : t.rozetVurgu,
                    ikon: _sonKaynak == 'web'
                        ? LucideIcons.globe
                        : LucideIcons.wandSparkles,
                    kucukMu: true,
                  ),
                ],
                if (_hata != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _hata!,
                    style: TextStyle(
                      color: t.hataKirmizi,
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                AnaButon(
                  etiket: m.aiGenerateAndApply,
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
                    label: Text(m.pickPhotoBackground),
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
