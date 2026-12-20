import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:video_player/video_player.dart';

/// Telegram / WhatsApp tarzı dairesel video notu canlı oynatıcısı.
///
/// Dokunulduğunda yerel dosyayı veya Supabase imzalı URL'yi `ClipOval` içinde
/// doğrudan oynatır / duraklatır.
class DaireselVideoOynatici extends ConsumerStatefulWidget {
  /// [DaireselVideoOynatici] oluşturur.
  const DaireselVideoOynatici({
    required this.ustveri,
    required this.metinRengi,
    this.odaId = '',
    super.key,
  });

  final Map<String, dynamic> ustveri;
  final Color metinRengi;
  final String odaId;

  @override
  ConsumerState<DaireselVideoOynatici> createState() =>
      _DaireselVideoOynaticiState();
}

class _DaireselVideoOynaticiState extends ConsumerState<DaireselVideoOynatici> {
  VideoPlayerController? _denetleyici;
  bool _yukleniyor = false;
  bool _oynatiliyor = false;

  Future<void> _oynatVeyaDuraklat() async {
    if (_denetleyici != null) {
      if (_denetleyici!.value.isPlaying) {
        await _denetleyici!.pause();
        if (mounted) setState(() => _oynatiliyor = false);
      } else {
        await _denetleyici!.play();
        if (mounted) setState(() => _oynatiliyor = true);
      }
      return;
    }

    setState(() => _yukleniyor = true);
    try {
      final yerelYol = widget.ustveri['local_path'] as String?;
      final depolamaYolu = widget.ustveri['storage_path'] as String?;
      VideoPlayerController? ctrl;

      if (yerelYol != null && File(yerelYol).existsSync()) {
        ctrl = VideoPlayerController.file(File(yerelYol));
      } else if (depolamaYolu != null && depolamaYolu.isNotEmpty) {
        final kova =
            (widget.ustveri['storage_bucket'] as String?) ?? 'chat-media';
        final sonuc = await ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.odaId,
              depolamaYolu: depolamaYolu,
              depolamaKovasi: kova,
            );
        if (sonuc case Basarili<String>(:final veri)) {
          ctrl = VideoPlayerController.networkUrl(Uri.parse(veri));
        }
      }

      if (ctrl == null) return;
      await ctrl.initialize();
      await ctrl.setLooping(true);
      await ctrl.play();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _denetleyici = ctrl;
        _oynatiliyor = true;
      });
    } finally {
      if (mounted) setState(() => _yukleniyor = false);
    }
  }

  @override
  void dispose() {
    _denetleyici?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final sure = (widget.ustveri['duration_sec'] as num?)?.toInt() ?? 0;
    final d = _denetleyici;

    return GestureDetector(
      onTap: _oynatVeyaDuraklat,
      child: Container(
        width: 170,
        height: 170,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: _oynatiliyor ? t.cevrimiciYesil : t.anaVurgu,
            width: 3,
          ),
        ),
        child: ClipOval(
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (d != null && d.value.isInitialized)
                Positioned.fill(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: d.value.size.width,
                      height: d.value.size.height,
                      child: VideoPlayer(d),
                    ),
                  ),
                )
              else
                Positioned.fill(
                  child: ColoredBox(color: t.arkaPlan.withValues(alpha: 0.65)),
                ),
              if (_yukleniyor)
                CircularProgressIndicator(color: t.anaVurgu, strokeWidth: 2.5)
              else if (!_oynatiliyor)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.play,
                    size: 28,
                    color: Colors.white,
                  ),
                ),
              Positioned(
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${sure}s',
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
