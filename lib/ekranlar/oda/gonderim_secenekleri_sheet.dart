import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Gönder butonuna uzun basıldığında seçilen özel gönderim ayarları.
class GonderimSecimi {
  /// [GonderimSecimi] oluşturur.
  const GonderimSecimi({
    this.efekt = MesajEfekti.yok,
    this.spoilerMi = false,
    this.sessizMi = false,
    this.zamanlanmisTarih,
  });

  final MesajEfekti efekt;
  final bool spoilerMi;
  final bool sessizMi;
  final DateTime? zamanlanmisTarih;
}

/// Gönder butonuna uzun basınca açılan Efekt / Spoiler / Sessiz / Zamanla menüsü.
Future<GonderimSecimi?> gonderimSecenekleriSheetAc(BuildContext context) {
  final t = context.tokenlar;
  return showModalBottomSheet<GonderimSecimi>(
    context: context,
    backgroundColor: t.yuzey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (_) => const _GonderimSecenekleriIcerigi(),
  );
}

class _GonderimSecenekleriIcerigi extends StatefulWidget {
  const _GonderimSecenekleriIcerigi();

  @override
  State<_GonderimSecenekleriIcerigi> createState() =>
      _GonderimSecenekleriIcerigiState();
}

class _GonderimSecenekleriIcerigiState
    extends State<_GonderimSecenekleriIcerigi> {
  MesajEfekti _efekt = MesajEfekti.yok;
  bool _spoilerMi = false;
  bool _sessizMi = false;
  DateTime? _zamanlanmisTarih;

  Future<void> _zamanSec() async {
    final simdi = DateTime.now();
    final tarih = await showDatePicker(
      context: context,
      initialDate: simdi,
      firstDate: simdi,
      lastDate: simdi.add(const Duration(days: 30)),
    );
    if (tarih == null || !mounted) return;
    final saat = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(simdi.add(const Duration(minutes: 15))),
    );
    if (saat == null || !mounted) return;
    setState(() {
      _zamanlanmisTarih = DateTime(
        tarih.year,
        tarih.month,
        tarih.day,
        saat.hour,
        saat.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.metinler.sendOptionsTitle,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.metinler.messageEffectLabel,
              style: TextStyle(color: t.ikincilMetin, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (efekt, ad, ikon) in <(MesajEfekti, String, IconData)>[
                  (MesajEfekti.yok, context.metinler.effectStandard, LucideIcons.messageSquare),
                  (MesajEfekti.konfeti, context.metinler.effectConfetti, LucideIcons.sparkles),
                  (MesajEfekti.hediye, context.metinler.effectGift, LucideIcons.gift),
                  (MesajEfekti.fisilti, context.metinler.effectWhisper, LucideIcons.volume1),
                  (MesajEfekti.vurgu, context.metinler.effectEmphasis, LucideIcons.zap),
                ])
                  ChoiceChip(
                    avatar: Icon(
                      ikon,
                      size: 14,
                      color: _efekt == efekt ? t.vurguUstuMetin : t.ikincilMetin,
                    ),
                    label: Text(ad),
                    selected: _efekt == efekt,
                    selectedColor: t.anaVurgu,
                    backgroundColor: t.yukseltilmisYuzey,
                    labelStyle: TextStyle(
                      color: _efekt == efekt ? t.vurguUstuMetin : t.anaMetin,
                      fontSize: 12,
                    ),
                    onSelected: (_) => setState(() => _efekt = efekt),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: t.anaVurgu,
              title: Text(
                context.metinler.spoilerHideTitle,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
              ),
              subtitle: Text(
                context.metinler.spoilerHideSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 11),
              ),
              value: _spoilerMi,
              onChanged: (v) => setState(() => _spoilerMi = v),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: t.anaVurgu,
              title: Text(
                context.metinler.silentSendTitle,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
              ),
              subtitle: Text(
                context.metinler.silentSendSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 11),
              ),
              value: _sessizMi,
              onChanged: (v) => setState(() => _sessizMi = v),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(LucideIcons.clock, color: t.anaVurgu, size: 20),
              title: Text(
                _zamanlanmisTarih == null
                    ? context.metinler.addScheduledSend
                    : context.metinler.scheduledFor(
                        TarihBicimleyici.tamTarihSaat(_zamanlanmisTarih!),
                      ),
                style: TextStyle(color: t.anaMetin, fontSize: 14),
              ),
              trailing: _zamanlanmisTarih != null
                  ? IconButton(
                      icon: Icon(LucideIcons.x, size: 16, color: t.ikincilMetin),
                      onPressed: () => setState(() => _zamanlanmisTarih = null),
                    )
                  : Icon(LucideIcons.chevronRight, color: t.ikincilMetin, size: 18),
              onTap: _zamanSec,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: t.anaVurgu,
                  foregroundColor: t.vurguUstuMetin,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () => Navigator.of(context).pop(
                  GonderimSecimi(
                    efekt: _efekt,
                    spoilerMi: _spoilerMi,
                    sessizMi: _sessizMi,
                    zamanlanmisTarih: _zamanlanmisTarih,
                  ),
                ),
                icon: const Icon(LucideIcons.send, size: 16),
                label: Text(
                  _zamanlanmisTarih == null
                      ? context.metinler.sendWithThisSetting
                      : context.metinler.scheduleAndSend,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
