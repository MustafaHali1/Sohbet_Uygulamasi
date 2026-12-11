import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/ses_ve_video_notu_motoru.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Sesli mesaj kaydı sırasında giriş çubuğunun yerini alan canlı süre ve
/// iptal / gönder çubuğu.
class SesliMesajKayitCubugu extends StatefulWidget {
  /// [SesliMesajKayitCubugu] oluşturur.
  const SesliMesajKayitCubugu({
    required this.iptalEdildi,
    required this.tamamlandi,
    super.key,
  });

  /// Kullanıcı kaydı iptal ettiğinde çağrılır.
  final VoidCallback iptalEdildi;

  /// Kullanıcı kaydı gönder butonuna bastığında çağrılır.
  final VoidCallback tamamlandi;

  @override
  State<SesliMesajKayitCubugu> createState() => _SesliMesajKayitCubuguState();
}

class _SesliMesajKayitCubuguState extends State<SesliMesajKayitCubugu> {
  Timer? _sayac;
  int _saniye = 0;

  @override
  void initState() {
    super.initState();
    _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _saniye++);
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: t.yuzey,
          border: Border(top: BorderSide(color: t.hataKirmizi.withValues(alpha: 0.4))),
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(LucideIcons.trash2, size: 20, color: t.hataKirmizi),
              tooltip: 'Kaydı İptal Et',
              onPressed: widget.iptalEdildi,
            ),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: t.hataKirmizi,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Kaydediliyor  $dk:$sn',
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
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
                      'Gönder',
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

/// 40 barlık normalize dalga formu, oynat/duraklat ve `1.0x / 1.5x / 2.0x`
/// hız seçiciye sahip sesli mesaj balonu.
class SesliMesajBalonu extends ConsumerStatefulWidget {
  /// [SesliMesajBalonu] oluşturur.
  const SesliMesajBalonu({
    required this.mesajId,
    required this.ustveri,
    required this.metinRengi,
    super.key,
  });

  /// Oynatıcı tekilliği için mesaj kimliği.
  final String mesajId;

  /// `duration_ms`, `waveform`, `local_path` veya `storage_path` içeren üstveri.
  final Map<String, dynamic> ustveri;

  /// Balon içindeki ön plan metin/ikon rengi.
  final Color metinRengi;

  @override
  ConsumerState<SesliMesajBalonu> createState() => _SesliMesajBalonuState();
}

class _SesliMesajBalonuState extends ConsumerState<SesliMesajBalonu> {
  bool _oynatiliyor = false;
  double _hiz = 1.0;

  List<double> get _dalgaBarlari {
    final ham = widget.ustveri['waveform'];
    if (ham is List && ham.isNotEmpty) {
      return ham.map((e) => (e as num).toDouble().clamp(0.08, 1.0)).toList();
    }
    return List<double>.filled(DalgaFormuCikarici.hedefBarSayisi, 0.28);
  }

  String get _sureMetni {
    final ms = (widget.ustveri['duration_ms'] as num?)?.toInt() ?? 0;
    final snToplam = (ms / 1000).round();
    final dk = (snToplam ~/ 60).toString().padLeft(2, '0');
    final sn = (snToplam % 60).toString().padLeft(2, '0');
    return '$dk:$sn';
  }

  Future<void> _oynatVeyaDuraklat() async {
    final oynatici = ref.read(genelMedyaOynaticiProvider);
    final yerelYol = widget.ustveri['local_path'] as String?;
    final depolamaYolu = widget.ustveri['storage_path'] as String?;

    if (_oynatiliyor) {
      await oynatici.duraklat();
      if (mounted) setState(() => _oynatiliyor = false);
      return;
    }

    if (yerelYol != null && yerelYol.isNotEmpty) {
      await oynatici.oynat(
        mesajId: widget.mesajId,
        yerelDosyaYolu: yerelYol,
      );
      if (mounted) setState(() => _oynatiliyor = true);
    } else if (depolamaYolu != null && depolamaYolu.isNotEmpty) {
      final url = await ref
          .read(supabaseIstemciProvider)
          .storage
          .from('chat-media')
          .createSignedUrl(depolamaYolu, 3600);
      await oynatici.oynat(mesajId: widget.mesajId, imzaliUrl: url);
      if (mounted) setState(() => _oynatiliyor = true);
    }
  }

  Future<void> _hizDegistir() async {
    final yeniHiz = await ref.read(genelMedyaOynaticiProvider).hizDegistir();
    if (mounted) setState(() => _hiz = yeniHiz);
  }

  @override
  Widget build(BuildContext context) {
    final barlar = _dalgaBarlari;
    return SizedBox(
      width: 245,
      child: Row(
        children: [
          GestureDetector(
            onTap: _oynatVeyaDuraklat,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: widget.metinRengi.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _oynatiliyor ? LucideIcons.pause : LucideIcons.play,
                size: 16,
                color: widget.metinRengi,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 26,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var i = 0; i < barlar.length; i += 2)
                        Container(
                          width: 2.5,
                          height: 6 + (barlar[i] * 20),
                          decoration: BoxDecoration(
                            color: widget.metinRengi.withValues(
                              alpha: _oynatiliyor ? 0.95 : 0.65,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _sureMetni,
                  style: TextStyle(
                    color: widget.metinRengi.withValues(alpha: 0.78),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: _hizDegistir,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: widget.metinRengi.withValues(alpha: 0.14),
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
