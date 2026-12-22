import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/onay_penceresi.dart';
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
  int _kalanHak = 5;
  DateTime? _sifirlamaZamani;
  Timer? _sayac;

  @override
  void initState() {
    super.initState();
    Future.microtask(_kotaYukle);
  }

  Future<void> _kotaYukle() async {
    final bilgi =
        await ref.read(ayarlarVeAiTemaDeposuProvider).aiTemaKotaBilgisiGetir();
    if (!mounted) return;
    setState(() {
      _kalanHak = bilgi.kalanHak;
      _sifirlamaZamani = bilgi.sifirlamaZamani;
    });
    if (_kalanHak == 0) _sayaciBaslat();
  }

  void _sayaciBaslat() {
    _sayac?.cancel();
    _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final hedef = _sifirlamaZamani;
      if (hedef == null || DateTime.now().toUtc().isAfter(hedef)) {
        _sayac?.cancel();
        setState(() {
          _kalanHak = 5;
          _sifirlamaZamani = null;
        });
      } else {
        setState(() {});
      }
    });
  }

  String _sayacMetni() {
    final hedef = _sifirlamaZamani;
    if (hedef == null) return '00:00:00';
    final fark = hedef.difference(DateTime.now().toUtc());
    if (fark.isNegative) return '00:00:00';
    final sa = fark.inHours.toString().padLeft(2, '0');
    final dk = (fark.inMinutes % 60).toString().padLeft(2, '0');
    final sn = (fark.inSeconds % 60).toString().padLeft(2, '0');
    return '$sa:$dk:$sn';
  }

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
    final secim = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (secim == null || !mounted) return;
    ref.read(temaDenetleyiciProvider.notifier).galeridenArkaPlanUygula(secim.path);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.metinler.photoBgApplied),
      ),
    );
  }

  @override
  void dispose() {
    _sayac?.cancel();
    _istek.dispose();
    super.dispose();
  }

  Future<void> _temaUret() async {
    if (_kalanHak <= 0) return;
    final m = context.metinler;
    final onay = await onayPenceresiAc(
      context,
      baslik: m.confirmAiQuotaTitle,
      aciklama: m.confirmAiQuotaBody(_kalanHak),
      ikon: LucideIcons.sparkles,
    );
    if (!onay || !mounted) return;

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
        final kalan = (veri['remaining_quota'] as num?)?.toInt();
        final resetIso = veri['next_reset_at'] as String?;
        setState(() {
          _sonKaynak = kaynak;
          if (kalan != null) _kalanHak = kalan.clamp(0, 5);
          if (_kalanHak == 0) {
            final nowUtc = DateTime.now().toUtc();
            _sifirlamaZamani = (resetIso != null ? DateTime.tryParse(resetIso) : null) ??
                DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day + 1);
            _sayaciBaslat();
          }
        });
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
        if (hata is KotaAsimHatasi) {
          final nowUtc = DateTime.now().toUtc();
          final parsed = DateTime.tryParse(hata.kullaniciMesaji);
          setState(() {
            _hata = null;
            _kalanHak = 0;
            _sifirlamaZamani = parsed ??
                DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day + 1);
          });
          _sayaciBaslat();
        } else {
          setState(() => _hata = hata.kullaniciMesaji);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;

    return UygulamaIskeleti(
      ortamIsigiGoster: true,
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
                  tiklandiginda: _kalanHak > 0 ? _temaUret : null,
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    _kalanHak <= 0
                        ? m.aiLimitReachedCountdown(_sayacMetni())
                        : m.aiRemainingQuotaLabel(_kalanHak),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _kalanHak <= 0 ? t.rozetVurgu : t.ikincilMetin,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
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
