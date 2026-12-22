import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Uygulama genelindeki tüm kritik, geri döndürülemez veya kota harcayan
/// işlemler için ortak tasarımlı ikili onay penceresi.
Future<bool> onayPenceresiAc(
  BuildContext context, {
  required String baslik,
  required String aciklama,
  String? onaylaMetni,
  IconData ikon = LucideIcons.triangleAlert,
  bool tehlikeliMi = false,
}) async {
  final t = context.tokenlar;
  final m = context.metinler;
  final vurguRenk = tehlikeliMi ? t.hataKirmizi : t.anaVurgu;

  final sonuc = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: t.yuzey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: t.inceKenarlik),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: vurguRenk.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(ikon, size: 18, color: vurguRenk),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              baslik,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      content: Text(
        aciklama,
        style: TextStyle(color: t.ikincilMetin, fontSize: 13.5, height: 1.4),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(
            m.cancelBtn,
            style: TextStyle(color: t.ikincilMetin, fontWeight: FontWeight.w600),
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: vurguRenk,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(onaylaMetni ?? m.confirmBtn),
        ),
      ],
    ),
  );

  return sonuc ?? false;
}
