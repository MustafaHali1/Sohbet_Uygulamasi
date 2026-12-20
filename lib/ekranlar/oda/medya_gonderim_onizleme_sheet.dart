import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:video_player/video_player.dart';

/// Önizleme ekranına verilen tekil medya öğesi.
class SecilenMedyaOgeleri {
  /// [SecilenMedyaOgeleri] oluşturur.
  const SecilenMedyaOgeleri({
    required this.dosyaYolu,
    required this.dosyaAdi,
    required this.dosyaBoyut,
    required this.videoMu,
    this.sureSaniye = 0,
  });

  final String dosyaYolu;
  final String dosyaAdi;
  final int dosyaBoyut;
  final bool videoMu;
  final int sureSaniye;
}

/// Gönderim öncesi editörden dönen onaylı medya paketi.
class MedyaGonderimSecimi {
  /// [MedyaGonderimSecimi] oluşturur.
  const MedyaGonderimSecimi({
    required this.medyalar,
    required this.altyazi,
    required this.tekSeferlikMi,
  });

  final List<SecilenMedyaOgeleri> medyalar;
  final String altyazi;
  final bool tekSeferlikMi;
}

/// WhatsApp tarzı tam ekran fotoğraf/video gönderim editörü (çoklu seçim,
/// video oynatma, altyazı ve 1 Kez Görüntüle).
class MedyaGonderimOnizlemeSheet extends StatefulWidget {
  /// [MedyaGonderimOnizlemeSheet] oluşturur.
  const MedyaGonderimOnizlemeSheet({
    required this.medyalar,
    super.key,
  });

  final List<SecilenMedyaOgeleri> medyalar;

  /// Yarım/büyük modal sheet olarak WhatsApp tarzı medya editörünü açar.
  static Future<MedyaGonderimSecimi?> ac(
    BuildContext context, {
    required List<SecilenMedyaOgeleri> medyalar,
  }) {
    return showModalBottomSheet<MedyaGonderimSecimi>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.88,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          child: MedyaGonderimOnizlemeSheet(medyalar: medyalar),
        ),
      ),
    );
  }

  @override
  State<MedyaGonderimOnizlemeSheet> createState() =>
      _MedyaGonderimOnizlemeSheetState();
}

class _MedyaGonderimOnizlemeSheetState
    extends State<MedyaGonderimOnizlemeSheet> {
  final _altyaziCtrl = TextEditingController();
  late final PageController _sayfaCtrl;
  final Map<int, int> _videoSureleri = {};
  int _aktifIndeks = 0;
  bool _tekSeferlikMi = false;

  @override
  void initState() {
    super.initState();
    _sayfaCtrl = PageController();
  }

  @override
  void dispose() {
    _altyaziCtrl.dispose();
    _sayfaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Üst bar: Kapat + Sayaç
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.x, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  if (widget.medyalar.length > 1)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_aktifIndeks + 1} / ${widget.medyalar.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Orta: Tam ekran kaydırılabilir fotoğraf / video önizleme
            Expanded(
              child: PageView.builder(
                controller: _sayfaCtrl,
                itemCount: widget.medyalar.length,
                onPageChanged: (i) => setState(() => _aktifIndeks = i),
                itemBuilder: (_, i) {
                  final oge = widget.medyalar[i];
                  if (oge.videoMu) {
                    return _VideoOnizlemeOynatici(
                      dosyaYolu: oge.dosyaYolu,
                      vurguRengi: t.anaVurgu,
                      sureBulundu: (sn) => _videoSureleri[i] = sn,
                    );
                  }
                  return InteractiveViewer(
                    maxScale: 4,
                    child: Center(
                      child: Image.file(
                        File(oge.dosyaYolu),
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),
            // Birden fazla medya varsa küçük şerit
            if (widget.medyalar.length > 1)
              SizedBox(
                height: 60,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.medyalar.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 6),
                  itemBuilder: (_, i) {
                    final oge = widget.medyalar[i];
                    final secili = i == _aktifIndeks;
                    return GestureDetector(
                      onTap: () => _sayfaCtrl.animateToPage(
                        i,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOut,
                      ),
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: secili ? t.anaVurgu : Colors.white24,
                            width: secili ? 2.5 : 1,
                          ),
                          color: Colors.white10,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: oge.videoMu
                              ? const Icon(
                                  LucideIcons.video,
                                  color: Colors.white70,
                                  size: 20,
                                )
                              : Image.file(
                                  File(oge.dosyaYolu),
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            // Alt çubuk: Altyazı + 1 Kez Görüntüle + Yuvarlak Gönder
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _altyaziCtrl,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                              maxLines: 3,
                              minLines: 1,
                              decoration: InputDecoration(
                                hintText: m.captionHint,
                                hintStyle: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 13,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: m.viewOnceBadge,
                            onPressed: () =>
                                setState(() => _tekSeferlikMi = !_tekSeferlikMi),
                            icon: Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _tekSeferlikMi
                                    ? t.anaVurgu
                                    : Colors.transparent,
                                border: Border.all(
                                  color: _tekSeferlikMi
                                      ? t.anaVurgu
                                      : Colors.white60,
                                  width: 1.6,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      final guncel = [
                        for (var i = 0; i < widget.medyalar.length; i++)
                          SecilenMedyaOgeleri(
                            dosyaYolu: widget.medyalar[i].dosyaYolu,
                            dosyaAdi: widget.medyalar[i].dosyaAdi,
                            dosyaBoyut: widget.medyalar[i].dosyaBoyut,
                            videoMu: widget.medyalar[i].videoMu,
                            sureSaniye: _videoSureleri[i] ??
                                widget.medyalar[i].sureSaniye,
                          ),
                      ];
                      Navigator.of(context).pop(
                        MedyaGonderimSecimi(
                          medyalar: guncel,
                          altyazi: _altyaziCtrl.text.trim(),
                          tekSeferlikMi: _tekSeferlikMi,
                        ),
                      );
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: t.anaVurgu,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.send,
                        size: 20,
                        color: t.vurguUstuMetin,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoOnizlemeOynatici extends StatefulWidget {
  const _VideoOnizlemeOynatici({
    required this.dosyaYolu,
    required this.vurguRengi,
    required this.sureBulundu,
  });

  final String dosyaYolu;
  final Color vurguRengi;
  final ValueChanged<int> sureBulundu;

  @override
  State<_VideoOnizlemeOynatici> createState() => _VideoOnizlemeOynaticiState();
}

class _VideoOnizlemeOynaticiState extends State<_VideoOnizlemeOynatici> {
  VideoPlayerController? _ctrl;

  @override
  void initState() {
    super.initState();
    _baslat();
  }

  Future<void> _baslat() async {
    final c = VideoPlayerController.file(File(widget.dosyaYolu));
    await c.initialize();
    await c.setLooping(true);
    widget.sureBulundu(c.value.duration.inSeconds);
    if (!mounted) {
      await c.dispose();
      return;
    }
    setState(() => _ctrl = c);
  }

  @override
  void dispose() {
    _ctrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _ctrl;
    if (c == null || !c.value.isInitialized) {
      return Center(
        child: CircularProgressIndicator(color: widget.vurguRengi),
      );
    }
    return GestureDetector(
      onTap: () {
        setState(() {
          if (c.value.isPlaying) {
            c.pause();
          } else {
            c.play();
          }
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(aspectRatio: c.value.aspectRatio, child: VideoPlayer(c)),
          if (!c.value.isPlaying)
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.play,
                color: Colors.white,
                size: 26,
              ),
            ),
        ],
      ),
    );
  }
}
