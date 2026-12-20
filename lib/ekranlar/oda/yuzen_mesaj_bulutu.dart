import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Yüzen Mesaj Aksiyon Bulutu aksiyon türleri.
enum MesajAksiyonu {
  yanitla,
  altTartisma,
  banaHatirlat,
  yildizla,
  sabitle,
  ilet,
  duzenle,
  bilgi,
  sil,
}

/// Telegram / WhatsApp iOS tarzı **Yüzen Mesaj Aksiyon Bulutu (Floating Popover)**.
///
/// Arka plan hafif bulanıklaşır (`BackdropFilter`), seçili mesaj net kalır;
/// mesajın hemen üstünde 6 hızlı tepki bulutu, hemen altında 220px kompakt
/// Lucide aksiyon menüsü açılır.
Future<void> yuzenMesajBulutuGoster({
  required BuildContext context,
  required MesajModeli mesaj,
  required ValueChanged<String> tepkiSecildi,
  required ValueChanged<MesajAksiyonu> aksiyonSecildi,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: context.metinler.messageActionsSemantic,
    barrierColor: Colors.black.withValues(alpha: 0.48),
    transitionDuration: const Duration(milliseconds: 160),
    pageBuilder: (dialogCtx, _, __) {
      return _YuzenMesajBulutuIcerigi(
        mesaj: mesaj,
        tepkiSecildi: (emoji) {
          Navigator.of(dialogCtx).pop();
          tepkiSecildi(emoji);
        },
        aksiyonSecildi: (aksiyon) {
          Navigator.of(dialogCtx).pop();
          aksiyonSecildi(aksiyon);
        },
      );
    },
  );
}

class _YuzenMesajBulutuIcerigi extends StatelessWidget {
  const _YuzenMesajBulutuIcerigi({
    required this.mesaj,
    required this.tepkiSecildi,
    required this.aksiyonSecildi,
  });

  final MesajModeli mesaj;
  final ValueChanged<String> tepkiSecildi;
  final ValueChanged<MesajAksiyonu> aksiyonSecildi;

  static const _hizliTepkiler = ['👍', '❤️', '😂', '🔥', '😮', '👏'];

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Material(
        color: Colors.transparent,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Mesajın hemen üstündeki 6 hızlı tepki bulutu
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: t.yuzey,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: t.inceKenarlik),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final e in _hizliTepkiler)
                        InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => tepkiSecildi(e),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 4,
                            ),
                            child: Text(e, style: const TextStyle(fontSize: 20)),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                // 2. Seçili mesajın net önizlemesi
                Container(
                  constraints: const BoxConstraints(maxWidth: 280),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: t.gelenBalon,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: t.anaVurgu.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    mesaj.icerik ?? context.metinler.mediaOrFileMessage,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 10),
                // 3. Mesajın hemen altındaki 220px kompakt yüzen aksiyon menüsü
                Container(
                  width: 224,
                  decoration: BoxDecoration(
                    color: t.yuzey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.inceKenarlik),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _satir(t, LucideIcons.reply, context.metinler.reply, MesajAksiyonu.yanitla),
                      _satir(t, LucideIcons.messagesSquare, context.metinler.thread, MesajAksiyonu.altTartisma),
                      _satir(t, LucideIcons.bellRing, context.metinler.remindMe, MesajAksiyonu.banaHatirlat),
                      _satir(t, LucideIcons.star, context.metinler.star, MesajAksiyonu.yildizla),
                      _satir(t, LucideIcons.pin, context.metinler.pin, MesajAksiyonu.sabitle),
                      _satir(t, LucideIcons.forward, context.metinler.forward, MesajAksiyonu.ilet),
                      _satir(t, LucideIcons.pencil, context.metinler.edit, MesajAksiyonu.duzenle),
                      _satir(t, LucideIcons.info, context.metinler.messageInfo, MesajAksiyonu.bilgi),
                      Divider(height: 1, color: t.inceKenarlik),
                      _satir(
                        t,
                        LucideIcons.trash2,
                        context.metinler.delete,
                        MesajAksiyonu.sil,
                        tehlikeMi: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _satir(
    UygulamaRenkTokenlari t,
    IconData ikon,
    String etiket,
    MesajAksiyonu aksiyon, {
    bool tehlikeMi = false,
  }) {
    final renk = tehlikeMi ? const Color(0xFFF87171) : t.anaMetin;
    return InkWell(
      onTap: () => aksiyonSecildi(aksiyon),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Icon(ikon, size: 16, color: renk),
            const SizedBox(width: 10),
            Text(
              etiket,
              style: TextStyle(
                color: renk,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
