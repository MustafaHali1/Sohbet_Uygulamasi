import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Dairesel Video Notu kayıt sonucu.
class VideoNotuKayitSonucu {
  /// [VideoNotuKayitSonucu] oluşturur.
  const VideoNotuKayitSonucu({
    required this.dosyaYolu,
    required this.sureSaniye,
  });

  final String dosyaYolu;
  final int sureSaniye;
}

/// M4 — 1:1 Dairesel Video Notu (maks. 60 sn) kamera kayıt penceresi.
class DaireselVideoNotuSayfasi extends StatefulWidget {
  /// [DaireselVideoNotuSayfasi] oluşturur.
  const DaireselVideoNotuSayfasi({super.key});

  /// Dairesel video notu kayıt modalını açar ve kayıt sonucunu döner.
  static Future<VideoNotuKayitSonucu?> ac(BuildContext context) {
    return showModalBottomSheet<VideoNotuKayitSonucu>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DaireselVideoNotuSayfasi(),
    );
  }

  @override
  State<DaireselVideoNotuSayfasi> createState() =>
      _DaireselVideoNotuSayfasiState();
}

class _DaireselVideoNotuSayfasiState extends State<DaireselVideoNotuSayfasi> {
  List<CameraDescription> _kameralar = const [];
  CameraController? _denetleyici;
  int _seciliKamera = 0;
  bool _kaydediyor = false;
  int _gecenSaniye = 0;
  String? _hata;
  Timer? _sayac;

  @override
  void initState() {
    super.initState();
    _kamerayiHazirla();
  }

  Future<void> _kamerayiHazirla() async {
    try {
      _kameralar = await availableCameras();
      if (_kameralar.isEmpty) {
        if (mounted) setState(() => _hata = context.metinler.noCameraAvailable);
        return;
      }
      // Ön kamera varsa öncelikli seç
      final onIndeks = _kameralar.indexWhere(
        (k) => k.lensDirection == CameraLensDirection.front,
      );
      _seciliKamera = onIndeks >= 0 ? onIndeks : 0;
      await _kameraBaslat(_seciliKamera);
    } on Object catch (e) {
      if (mounted) setState(() => _hata = context.metinler.cameraInitFailed('$e'));
    }
  }

  Future<void> _kameraBaslat(int indeks) async {
    await _denetleyici?.dispose();
    final d = CameraController(
      _kameralar[indeks],
      ResolutionPreset.medium,
    );
    await d.initialize();
    if (!mounted) {
      await d.dispose();
      return;
    }
    setState(() => _denetleyici = d);
  }

  Future<void> _kayitBaslatVeyaBitir() async {
    final d = _denetleyici;
    if (d == null || !d.value.isInitialized) return;

    if (!_kaydediyor) {
      await d.startVideoRecording();
      setState(() {
        _kaydediyor = true;
        _gecenSaniye = 0;
      });
      _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _gecenSaniye++);
        if (_gecenSaniye >= UygulamaSinirlari.azamiVideoNotuSaniye) {
          _kayitBaslatVeyaBitir();
        }
      });
    } else {
      _sayac?.cancel();
      final dosya = await d.stopVideoRecording();
      if (!mounted) return;
      Navigator.of(context).pop(
        VideoNotuKayitSonucu(
          dosyaYolu: dosya.path,
          sureSaniye: _gecenSaniye.clamp(1, UygulamaSinirlari.azamiVideoNotuSaniye),
        ),
      );
    }
  }

  @override
  void dispose() {
    _sayac?.cancel();
    _denetleyici?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final d = _denetleyici;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      decoration: BoxDecoration(
        color: t.yuzey,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  'Dairesel Video Notu',
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_gecenSaniye}s / ${UygulamaSinirlari.azamiVideoNotuSaniye}s',
                  style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (_hata != null)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(_hata!, style: TextStyle(color: t.hataKirmizi)),
              )
            else if (d == null || !d.value.isInitialized)
              const SizedBox(
                height: 220,
                child: Center(child: CircularProgressIndicator()),
              )
            else
              Container(
                width: 220,
                height: 220,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _kaydediyor ? t.hataKirmizi : t.anaVurgu,
                    width: 3,
                  ),
                ),
                child: ClipOval(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: d.value.previewSize?.height ?? 220,
                      height: d.value.previewSize?.width ?? 220,
                      child: CameraPreview(d),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(LucideIcons.x, color: t.ikincilMetin),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                GestureDetector(
                  onTap: _kayitBaslatVeyaBitir,
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: _kaydediyor ? t.hataKirmizi : t.anaVurgu,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _kaydediyor ? LucideIcons.square : LucideIcons.video,
                      color: t.vurguUstuMetin,
                      size: 26,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.refreshCw, color: t.anaMetin),
                  onPressed: _kameralar.length > 1 && !_kaydediyor
                      ? () {
                          _seciliKamera = (_seciliKamera + 1) % _kameralar.length;
                          _kameraBaslat(_seciliKamera);
                        }
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
