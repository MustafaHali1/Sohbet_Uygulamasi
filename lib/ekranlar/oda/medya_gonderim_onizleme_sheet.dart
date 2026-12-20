import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Gönderilmeden önce seçilen fotoğraf/video için altyazı ve tek seferlik ayarı.
class MedyaGonderimSecimi {
  /// [MedyaGonderimSecimi] oluşturur.
  const MedyaGonderimSecimi({
    required this.altyazi,
    required this.tekSeferlikMi,
  });

  final String altyazi;
  final bool tekSeferlikMi;
}

/// Fotoğraf veya video seçildikten sonra altyazı ve 1 Kez Görüntüle seçimi
/// sunan önizleme penceresi.
class MedyaGonderimOnizlemeSheet extends StatefulWidget {
  /// [MedyaGonderimOnizlemeSheet] oluşturur.
  const MedyaGonderimOnizlemeSheet({
    required this.dosyaYolu,
    required this.videoMu,
    super.key,
  });

  final String dosyaYolu;
  final bool videoMu;

  /// Önizleme modalını açar ve kullanıcının onayladığı seçimi döner.
  static Future<MedyaGonderimSecimi?> ac(
    BuildContext context, {
    required String dosyaYolu,
    required bool videoMu,
  }) {
    final t = context.tokenlar;
    return showModalBottomSheet<MedyaGonderimSecimi>(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => MedyaGonderimOnizlemeSheet(
        dosyaYolu: dosyaYolu,
        videoMu: videoMu,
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
  bool _tekSeferlikMi = false;

  @override
  void dispose() {
    _altyaziCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;
    final dosya = File(widget.dosyaYolu);
    final boyutMb = dosya.existsSync()
        ? (dosya.lengthSync() / (1024 * 1024)).toStringAsFixed(2)
        : '0.00';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    m.mediaPreviewTitle,
                    style: TextStyle(
                      color: t.anaMetin,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(LucideIcons.x, color: t.ikincilMetin, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (!widget.videoMu && dosya.existsSync())
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 240),
                    child: Image.file(dosya, fit: BoxFit.cover),
                  ),
                )
              else
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    color: t.yukseltilmisYuzey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.inceKenarlik),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(LucideIcons.video, size: 36, color: t.anaVurgu),
                      const SizedBox(height: 8),
                      Text(
                        '${m.videoLabel} • $boyutMb MB',
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: _altyaziCtrl,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
                maxLines: 2,
                minLines: 1,
                decoration: InputDecoration(
                  hintText: m.captionHint,
                  hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 13),
                  filled: true,
                  fillColor: t.yukseltilmisYuzey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: t.anaVurgu,
                secondary: Icon(
                  LucideIcons.eyeOff,
                  size: 18,
                  color: _tekSeferlikMi ? t.anaVurgu : t.ikincilMetin,
                ),
                title: Text(
                  m.viewOnceBadge,
                  style: TextStyle(color: t.anaMetin, fontSize: 14),
                ),
                subtitle: Text(
                  m.viewOnceSubtitle,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                ),
                value: _tekSeferlikMi,
                onChanged: (v) => setState(() => _tekSeferlikMi = v),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: t.anaVurgu,
                  foregroundColor: t.vurguUstuMetin,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () => Navigator.of(context).pop(
                  MedyaGonderimSecimi(
                    altyazi: _altyaziCtrl.text.trim(),
                    tekSeferlikMi: _tekSeferlikMi,
                  ),
                ),
                icon: const Icon(LucideIcons.send, size: 16),
                label: Text(m.sendBtn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
