import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:http/http.dart' as http;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:video_player/video_player.dart';

/// Ekran 12 — Tam Ekran Fotoğraf/Video & `FLAG_SECURE` Korumalı 1 Kez Görüntüle Ekranı.
class MedyaOnizlemeEkrani extends ConsumerStatefulWidget {
  /// [MedyaOnizlemeEkrani] oluşturur.
  const MedyaOnizlemeEkrani({
    required this.baslik,
    this.tekSeferlikMi = false,
    this.videoMu = false,
    this.yerelYol,
    this.odaId,
    this.depolamaYolu,
    this.depolamaKovasi = 'chat-media',
    super.key,
  });

  final String baslik;
  final bool tekSeferlikMi;
  final bool videoMu;
  final String? yerelYol;
  final String? odaId;
  final String? depolamaYolu;
  final String depolamaKovasi;

  @override
  ConsumerState<MedyaOnizlemeEkrani> createState() =>
      _MedyaOnizlemeEkraniState();
}

class _MedyaOnizlemeEkraniState extends ConsumerState<MedyaOnizlemeEkrani> {
  final _ekranGuvenligi = const EkranGuvenligiServisi();
  VideoPlayerController? _videoDenetleyici;
  String? _uzakUrl;
  bool _yukleniyor = true;
  bool _kaydediliyor = false;
  String? _hata;

  @override
  void initState() {
    super.initState();
    if (widget.tekSeferlikMi) {
      _ekranGuvenligi.korumaAc();
    }
    Future.microtask(_medyayiHazirla);
  }

  Future<void> _medyayiHazirla() async {
    try {
      final yerel = widget.yerelYol;
      final yerelVar = yerel != null && File(yerel).existsSync();

      if (!yerelVar &&
          widget.odaId != null &&
          widget.depolamaYolu != null &&
          widget.depolamaYolu!.isNotEmpty) {
        final sonuc = await ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.odaId!,
              depolamaYolu: widget.depolamaYolu!,
              depolamaKovasi: widget.depolamaKovasi,
            );
        if (sonuc case Basarili<String>(:final veri)) {
          _uzakUrl = veri;
        } else if (sonuc case Basarisiz<String>(:final hata)) {
          _hata = hata.kullaniciMesaji;
        }
      }

      if (widget.videoMu) {
        VideoPlayerController? ctrl;
        if (yerelVar) {
          ctrl = VideoPlayerController.file(File(yerel));
        } else if (_uzakUrl != null) {
          ctrl = VideoPlayerController.networkUrl(Uri.parse(_uzakUrl!));
        }
        if (ctrl != null) {
          await ctrl.initialize();
          await ctrl.setLooping(true);
          await ctrl.play();
          _videoDenetleyici = ctrl;
        }
      }
    } on Object catch (e) {
      _hata = '$e';
    } finally {
      if (mounted) setState(() => _yukleniyor = false);
    }
  }

  Future<void> _galeriyeKaydet() async {
    if (widget.tekSeferlikMi || _kaydediliyor) return;
    final m = context.metinler;
    setState(() => _kaydediliyor = true);
    try {
      var yol = widget.yerelYol;
      if (yol == null || !File(yol).existsSync()) {
        if (_uzakUrl == null) return;
        final yanit = await http.get(Uri.parse(_uzakUrl!));
        if (yanit.statusCode != 200) return;
        final gecici = await getTemporaryDirectory();
        final uzanti = widget.videoMu ? '.mp4' : '.jpg';
        yol = p.join(
          gecici.path,
          'gal_${DateTime.now().millisecondsSinceEpoch}$uzanti',
        );
        await File(yol).writeAsBytes(yanit.bodyBytes);
      }
      if (widget.videoMu) {
        await Gal.putVideo(yol);
      } else {
        await Gal.putImage(yol);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(m.savedToGalleryMsg)),
        );
      }
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(m.operationFailed('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _kaydediliyor = false);
    }
  }

  @override
  void dispose() {
    _videoDenetleyici?.dispose();
    if (widget.tekSeferlikMi) {
      _ekranGuvenligi.korumaKapat();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;
    final yerelVar =
        widget.yerelYol != null && File(widget.yerelYol!).existsSync();

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        foregroundColor: Colors.white,
        title: Text(widget.baslik, style: const TextStyle(fontSize: 15)),
        actions: [
          if (widget.tekSeferlikMi)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: EtiketRozeti(
                  metin: m.viewOnceBadge,
                  renk: t.rozetVurgu,
                  ikon: LucideIcons.eyeOff,
                  kucukMu: true,
                ),
              ),
            )
          else if (!_yukleniyor && (yerelVar || _uzakUrl != null))
            IconButton(
              tooltip: m.saveToGalleryTooltip,
              icon: _kaydediliyor
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(LucideIcons.download, size: 20),
              onPressed: _galeriyeKaydet,
            ),
        ],
      ),
      body: Center(
        child: _yukleniyor
            ? CircularProgressIndicator(color: t.anaVurgu)
            : _hata != null
                ? Text(
                    _hata!,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  )
                : widget.videoMu
                    ? _videoGovdesi(t)
                    : _fotoGovdesi(yerelVar, t),
      ),
    );
  }

  Widget _fotoGovdesi(bool yerelVar, UygulamaRenkTokenlari t) {
    if (yerelVar) {
      return InteractiveViewer(
        maxScale: 4,
        child: Image.file(File(widget.yerelYol!), fit: BoxFit.contain),
      );
    }
    if (_uzakUrl != null) {
      return InteractiveViewer(
        maxScale: 4,
        child: CachedNetworkImage(
          imageUrl: _uzakUrl!,
          fit: BoxFit.contain,
          placeholder: (_, __) => CircularProgressIndicator(color: t.anaVurgu),
        ),
      );
    }
    return Text(
      widget.tekSeferlikMi
          ? context.metinler.screenshotProtectionActive
          : context.metinler.fullscreenMediaPreview,
      style: const TextStyle(color: Colors.white70, fontSize: 13),
    );
  }

  Widget _videoGovdesi(UygulamaRenkTokenlari t) {
    final ctrl = _videoDenetleyici;
    if (ctrl == null || !ctrl.value.isInitialized) {
      return CircularProgressIndicator(color: t.anaVurgu);
    }
    return GestureDetector(
      onTap: () {
        setState(() {
          if (ctrl.value.isPlaying) {
            ctrl.pause();
          } else {
            ctrl.play();
          }
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: ctrl.value.aspectRatio,
            child: VideoPlayer(ctrl),
          ),
          if (!ctrl.value.isPlaying)
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.play,
                color: Colors.white,
                size: 28,
              ),
            ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: VideoProgressIndicator(
              ctrl,
              allowScrubbing: true,
              colors: VideoProgressColors(
                playedColor: t.anaVurgu,
                bufferedColor: Colors.white30,
                backgroundColor: Colors.white12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
