import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/ses_ve_video_notu_motoru.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Sesli mesaj kaydı sırasında giriş çubuğunun yerini alan canlı süre,
/// duraklat/devam et ve iptal/gönder çubuğu.
class SesliMesajKayitCubugu extends StatefulWidget {
  /// [SesliMesajKayitCubugu] oluşturur.
  const SesliMesajKayitCubugu({
    required this.iptalEdildi,
    required this.tamamlandi,
    this.duraklatildi,
    this.devamEttirildi,
    super.key,
  });

  final VoidCallback iptalEdildi;
  final VoidCallback tamamlandi;
  final VoidCallback? duraklatildi;
  final VoidCallback? devamEttirildi;

  @override
  State<SesliMesajKayitCubugu> createState() => _SesliMesajKayitCubuguState();
}

class _SesliMesajKayitCubuguState extends State<SesliMesajKayitCubugu> {
  Timer? _sayac;
  int _saniye = 0;
  bool _duraklatildi = false;

  @override
  void initState() {
    super.initState();
    _sayaciBaslat();
  }

  void _sayaciBaslat() {
    _sayac?.cancel();
    _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_duraklatildi) setState(() => _saniye++);
    });
  }

  @override
  void dispose() {
    _sayac?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final dk = (_saniye ~/ 60).toString().padLeft(2, '0');
    final sn = (_saniye % 60).toString().padLeft(2, '0');

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: t.yuzey,
          border: Border(
            top: BorderSide(color: t.hataKirmizi.withValues(alpha: 0.4)),
          ),
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(LucideIcons.trash2, size: 20, color: t.hataKirmizi),
              tooltip: context.metinler.cancelRecordTooltip,
              onPressed: widget.iptalEdildi,
            ),
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: _duraklatildi ? t.rozetVurgu : t.hataKirmizi,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              _duraklatildi ? '${context.metinler.pausedLabel}  $dk:$sn' : '$dk:$sn',
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: Icon(
                _duraklatildi ? LucideIcons.mic : LucideIcons.pause,
                size: 20,
                color: t.anaVurgu,
              ),
              tooltip: _duraklatildi ? 'Devam Et' : 'Duraklat',
              onPressed: () {
                setState(() => _duraklatildi = !_duraklatildi);
                if (_duraklatildi) {
                  widget.duraklatildi?.call();
                } else {
                  widget.devamEttirildi?.call();
                }
              },
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: widget.tamamlandi,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: t.anaVurgu,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.send, size: 16, color: t.vurguUstuMetin),
                    const SizedBox(width: 6),
                    Text(
                      context.metinler.sendBtn,
                      style: TextStyle(
                        color: t.vurguUstuMetin,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// WhatsApp / Telegram tarzı **dokunup/sürükleyip ileri-geri sarılabilen**
/// 40-bar dalga formlu, canlı süre göstergeli ve `1.0x / 1.5x / 2.0x` hızlı
/// sesli mesaj balonu.
class SesliMesajBalonu extends ConsumerStatefulWidget {
  /// [SesliMesajBalonu] oluşturur.
  const SesliMesajBalonu({
    required this.mesajId,
    required this.ustveri,
    required this.metinRengi,
    this.odaId = '',
    super.key,
  });

  final String mesajId;
  final Map<String, dynamic> ustveri;
  final Color metinRengi;
  final String odaId;

  @override
  ConsumerState<SesliMesajBalonu> createState() => _SesliMesajBalonuState();
}

class _SesliMesajBalonuState extends ConsumerState<SesliMesajBalonu> {
  StreamSubscription<Duration>? _konumAboneligi;
  StreamSubscription<Duration?>? _sureAboneligi;
  StreamSubscription<PlayerState>? _durumAboneligi;

  bool _oynatiliyor = false;
  bool _yukleniyor = false;
  double _hiz = 1.0;
  Duration _konum = Duration.zero;
  Duration _toplamSure = Duration.zero;
  double? _suruklemeOrani;

  @override
  void initState() {
    super.initState();
    final hamMs = (widget.ustveri['duration_ms'] as num?)?.toInt() ?? 0;
    _toplamSure = Duration(milliseconds: hamMs);
    _dinleyicileriBagla();
  }

  void _dinleyicileriBagla() {
    final oynatici = ref.read(genelMedyaOynaticiProvider);
    _konumAboneligi = oynatici.konumAkisi.listen((pos) {
      if (!mounted) return;
      if (oynatici.aktifMesajId == widget.mesajId) {
        setState(() => _konum = pos);
      }
    });
    _sureAboneligi = oynatici.sureAkisi.listen((dur) {
      if (!mounted || dur == null) return;
      if (oynatici.aktifMesajId == widget.mesajId) {
        setState(() => _toplamSure = dur);
      }
    });
    _durumAboneligi = oynatici.durumAkisi.listen((st) {
      if (!mounted) return;
      if (oynatici.aktifMesajId != widget.mesajId) {
        if (_oynatiliyor) setState(() => _oynatiliyor = false);
        return;
      }
      if (st.processingState == ProcessingState.completed) {
        setState(() {
          _oynatiliyor = false;
          _konum = Duration.zero;
        });
      } else {
        setState(() => _oynatiliyor = st.playing);
      }
    });
  }

  @override
  void dispose() {
    unawaited(_konumAboneligi?.cancel());
    unawaited(_sureAboneligi?.cancel());
    unawaited(_durumAboneligi?.cancel());
    super.dispose();
  }

  List<double> get _dalgaBarlari {
    final ham = widget.ustveri['waveform'];
    if (ham is List && ham.isNotEmpty) {
      return ham.map((e) => (e as num).toDouble().clamp(0.1, 1.0)).toList();
    }
    return List<double>.filled(DalgaFormuCikarici.hedefBarSayisi, 0.3);
  }

  double get _ilerlemeOrani {
    if (_suruklemeOrani != null) return _suruklemeOrani!;
    final toplamMs = _toplamSure.inMilliseconds;
    if (toplamMs <= 0) return 0.0;
    return (_konum.inMilliseconds / toplamMs).clamp(0.0, 1.0);
  }

  String _sureBicimle(Duration d) {
    final snToplam = d.inSeconds.clamp(0, 3599);
    final dk = (snToplam ~/ 60).toString().padLeft(2, '0');
    final sn = (snToplam % 60).toString().padLeft(2, '0');
    return '$dk:$sn';
  }

  Future<void> _oynatVeyaDuraklat() async {
    final oynatici = ref.read(genelMedyaOynaticiProvider);
    if (_oynatiliyor && oynatici.aktifMesajId == widget.mesajId) {
      await oynatici.duraklat();
      return;
    }

    setState(() => _yukleniyor = true);
    try {
      final yerelYol = widget.ustveri['local_path'] as String?;
      final depolamaYolu = widget.ustveri['storage_path'] as String?;
      if (yerelYol != null && yerelYol.isNotEmpty) {
        await oynatici.oynat(
          mesajId: widget.mesajId,
          yerelDosyaYolu: yerelYol,
        );
      } else if (depolamaYolu != null && depolamaYolu.isNotEmpty) {
        final kova =
            (widget.ustveri['storage_bucket'] as String?) ?? 'chat-media';
        final sonuc = await ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.odaId,
              depolamaYolu: depolamaYolu,
              depolamaKovasi: kova,
            );
        if (sonuc case Basarili<String>(:final veri)) {
          await oynatici.oynat(mesajId: widget.mesajId, imzaliUrl: veri);
        }
      }
      if (mounted) setState(() => _hiz = oynatici.oynatmaHizi);
    } finally {
      if (mounted) setState(() => _yukleniyor = false);
    }
  }

  Future<void> _oranaSar(double oran) async {
    final oynatici = ref.read(genelMedyaOynaticiProvider);
    final sinirli = oran.clamp(0.0, 1.0);
    if (oynatici.aktifMesajId != widget.mesajId) {
      await _oynatVeyaDuraklat();
    }
    final hedefMs = (_toplamSure.inMilliseconds * sinirli).round();
    await oynatici.konumaSar(Duration(milliseconds: hedefMs));
  }

  Future<void> _hizDegistir() async {
    final yeniHiz = await ref.read(genelMedyaOynaticiProvider).hizDegistir();
    if (mounted) setState(() => _hiz = yeniHiz);
  }

  @override
  Widget build(BuildContext context) {
    final barlar = _dalgaBarlari;
    final gorunenBarSayisi = (barlar.length / 2).ceil();
    final oran = _ilerlemeOrani;
    final gosterilenSure = _suruklemeOrani != null
        ? Duration(
            milliseconds:
                (_toplamSure.inMilliseconds * _suruklemeOrani!).round(),
          )
        : (_konum > Duration.zero ? _konum : _toplamSure);

    return SizedBox(
      width: 255,
      child: Row(
        children: [
          GestureDetector(
            onTap: _oynatVeyaDuraklat,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: widget.metinRengi.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: _yukleniyor
                  ? Padding(
                      padding: const EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: widget.metinRengi,
                      ),
                    )
                  : Icon(
                      _oynatiliyor ? LucideIcons.pause : LucideIcons.play,
                      size: 17,
                      color: widget.metinRengi,
                    ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dokunup veya parmakla sürükleyerek anında ileri-geri sarma
                LayoutBuilder(
                  builder: (ctx, kisit) {
                    final genislik = kisit.maxWidth;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (d) {
                        HapticFeedback.selectionClick();
                        unawaited(_oranaSar(d.localPosition.dx / genislik));
                      },
                      onHorizontalDragUpdate: (d) {
                        setState(() {
                          _suruklemeOrani =
                              (d.localPosition.dx / genislik).clamp(0.0, 1.0);
                        });
                      },
                      onHorizontalDragEnd: (_) {
                        final hedef = _suruklemeOrani;
                        setState(() => _suruklemeOrani = null);
                        if (hedef != null) unawaited(_oranaSar(hedef));
                      },
                      child: SizedBox(
                        height: 30,
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for (var i = 0; i < gorunenBarSayisi; i++)
                                  Builder(
                                    builder: (_) {
                                      final barOrani = i / gorunenBarSayisi;
                                      final gectiMi = barOrani <= oran;
                                      final yukseklik =
                                          6 + (barlar[i * 2] * 22);
                                      return Container(
                                        width: 3,
                                        height: yukseklik,
                                        decoration: BoxDecoration(
                                          color: widget.metinRengi.withValues(
                                            alpha: gectiMi ? 1.0 : 0.35,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                      );
                                    },
                                  ),
                              ],
                            ),
                            Positioned(
                              left: (oran * (genislik - 10)).clamp(0.0, genislik - 10),
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: widget.metinRengi,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      '${_sureBicimle(gosterilenSure)} / ${_sureBicimle(_toplamSure)}',
                      style: TextStyle(
                        color: widget.metinRengi.withValues(alpha: 0.8),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _hizDegistir,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              decoration: BoxDecoration(
                color: widget.metinRengi.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${_hiz}x',
                style: TextStyle(
                  color: widget.metinRengi,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
