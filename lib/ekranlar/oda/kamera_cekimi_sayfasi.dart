import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Kamera çekimi sonucu.
class KameraCekimSonucu {
  /// [KameraCekimSonucu] oluşturur.
  const KameraCekimSonucu({
    required this.dosyaYolu,
    required this.videoMu,
  });

  final String dosyaYolu;
  final bool videoMu;
}

/// Sohbet odası içinden fotoğraf çekimi veya video kaydı yapan kamera sayfası.
class KameraCekimiSayfasi extends StatefulWidget {
  /// [KameraCekimiSayfasi] oluşturur.
  const KameraCekimiSayfasi({super.key});

  /// Tam ekran kamera çekim sayfasını açar ve çekilen medyayı döner.
  static Future<KameraCekimSonucu?> ac(BuildContext context) {
    return Navigator.of(context).push<KameraCekimSonucu>(
      MaterialPageRoute(builder: (_) => const KameraCekimiSayfasi()),
    );
  }

  @override
  State<KameraCekimiSayfasi> createState() => _KameraCekimiSayfasiState();
}

class _KameraCekimiSayfasiState extends State<KameraCekimiSayfasi> {
  List<CameraDescription> _kameralar = const [];
  CameraController? _denetleyici;
  int _seciliKamera = 0;
  bool _videoModu = false;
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
      final arka = _kameralar.indexWhere(
        (k) => k.lensDirection == CameraLensDirection.back,
      );
      _seciliKamera = arka >= 0 ? arka : 0;
      await _kameraBaslat(_seciliKamera);
    } on Object catch (e) {
      if (mounted) {
        setState(() => _hata = context.metinler.cameraInitFailed('$e'));
      }
    }
  }

  Future<void> _kameraBaslat(int indeks) async {
    await _denetleyici?.dispose();
    final d = CameraController(_kameralar[indeks], ResolutionPreset.high);
    await d.initialize();
    if (!mounted) {
      await d.dispose();
      return;
    }
    setState(() => _denetleyici = d);
  }

  Future<void> _cekimYap() async {
    final d = _denetleyici;
    if (d == null || !d.value.isInitialized) return;

    if (!_videoModu) {
      final foto = await d.takePicture();
      if (mounted) {
        Navigator.of(context).pop(
          KameraCekimSonucu(dosyaYolu: foto.path, videoMu: false),
        );
      }
      return;
    }

    if (!_kaydediyor) {
      await d.startVideoRecording();
      setState(() {
        _kaydediyor = true;
        _gecenSaniye = 0;
      });
      _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _gecenSaniye++);
      });
    } else {
      await _kaydiBitir();
    }
  }

  Future<void> _kaydiBitir() async {
    _sayac?.cancel();
    final d = _denetleyici;
    if (d == null || !_kaydediyor) return;
    final video = await d.stopVideoRecording();
    if (!mounted) return;
    setState(() => _kaydediyor = false);
    Navigator.of(context).pop(
      KameraCekimSonucu(dosyaYolu: video.path, videoMu: true),
    );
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
    final m = context.metinler;
    final d = _denetleyici;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_hata != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    _hata!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
              )
            else if (d == null || !d.value.isInitialized)
              Center(child: CircularProgressIndicator(color: t.anaVurgu))
            else
              Center(child: CameraPreview(d)),
            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.x, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  if (_kaydediyor)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: t.hataKirmizi,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(_gecenSaniye ~/ 60).toString().padLeft(2, '0')}:${(_gecenSaniye % 60).toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  const Spacer(),
                  if (_kameralar.length > 1 && !_kaydediyor)
                    IconButton(
                      icon: const Icon(
                        LucideIcons.refreshCw,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        _seciliKamera = (_seciliKamera + 1) % _kameralar.length;
                        _kameraBaslat(_seciliKamera);
                      },
                    ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 24,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!_kaydediyor)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _modSecici(m.photoLabel, !_videoModu, () {
                          setState(() => _videoModu = false);
                        }, t),
                        const SizedBox(width: 12),
                        _modSecici(m.videoLabel, _videoModu, () {
                          setState(() => _videoModu = true);
                        }, t),
                      ],
                    ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: _cekimYap,
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      padding: const EdgeInsets.all(6),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: _kaydediyor
                              ? BoxShape.rectangle
                              : BoxShape.circle,
                          borderRadius:
                              _kaydediyor ? BorderRadius.circular(8) : null,
                          color: _videoModu ? t.hataKirmizi : Colors.white,
                        ),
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

  Widget _modSecici(
    String etiket,
    bool secili,
    VoidCallback onTap,
    UygulamaRenkTokenlari t,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: secili ? t.anaVurgu : Colors.black54,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          etiket,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
