import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// `+` Ekleme Menüsü'nden seçilebilen zengin içerik aksiyonları.
enum EklemeAksiyonu {
  fotoSec,
  videoSec,
  kamera,
  dosyaYukle,
  anketOlustur,
  etkinlik,
  cizim,
}

/// Sohbet odası `+` butonuna basıldığında açılan WhatsApp tarzı ikon ızgarası.
Future<EklemeAksiyonu?> eklemeMenusuSheetAc(BuildContext context) {
  final t = context.tokenlar;
  final m = context.metinler;
  final secenekler = <(EklemeAksiyonu, String, IconData, Color)>[
    (
      EklemeAksiyonu.fotoSec,
      m.photoLabel,
      LucideIcons.image,
      t.anaVurgu,
    ),
    (
      EklemeAksiyonu.videoSec,
      m.videoLabel,
      LucideIcons.video,
      t.ikincilVurgu,
    ),
    (
      EklemeAksiyonu.kamera,
      m.cameraCaptureTitle,
      LucideIcons.camera,
      t.hataKirmizi,
    ),
    (
      EklemeAksiyonu.dosyaYukle,
      m.fileLabel,
      LucideIcons.fileText,
      t.ikincilVurgu,
    ),
    (
      EklemeAksiyonu.anketOlustur,
      m.pollTitle,
      LucideIcons.barChart2,
      t.rozetVurgu,
    ),
    (
      EklemeAksiyonu.etkinlik,
      m.eventTitle,
      LucideIcons.calendarDays,
      t.cevrimiciYesil,
    ),
    (
      EklemeAksiyonu.cizim,
      m.drawingTitle,
      LucideIcons.penTool,
      t.anaVurgu,
    ),
  ];

  return showModalBottomSheet<EklemeAksiyonu>(
    context: context,
    backgroundColor: t.yuzey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: t.inceKenarlik,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: secenekler.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 14,
                crossAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (_, i) {
                final (aksiyon, baslik, ikon, renk) = secenekler[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.of(ctx).pop(aksiyon),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: renk.withValues(alpha: 0.14),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: renk.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Icon(ikon, size: 22, color: renk),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        baslik,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

/// WhatsApp tarzı Anket oluşturma sayfası (dinamik seçenekler + çoklu seçim).
Future<({String soru, List<String> secenekler, bool cokluSecimMi})?>
    anketOlusturmaDiyaloguAc(BuildContext context) async {
  final t = context.tokenlar;
  final soruCtrl = TextEditingController();
  final secenekCtrller = [TextEditingController(), TextEditingController()];
  var cokluSecimMi = true;

  final sonuc =
      await showModalBottomSheet<({String soru, List<String> secenekler, bool cokluSecimMi})>(
    context: context,
    isScrollControlled: true,
    backgroundColor: t.yuzey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    context.metinler.createPollTitle,
                    style: TextStyle(
                      color: t.anaMetin,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(LucideIcons.x, color: t.ikincilMetin, size: 20),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _diyalogAlani(soruCtrl, 'Soru sor...', t),
              const SizedBox(height: 14),
              Text(
                context.metinler.optionsLabel,
                style: TextStyle(
                  color: t.ikincilMetin,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < secenekCtrller.length; i++) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: _diyalogAlani(
                          secenekCtrller[i],
                          context.metinler.optionNumberHint(i + 1),
                          t,
                          degistiginde: (val) {
                            if (i == secenekCtrller.length - 1 &&
                                val.trim().isNotEmpty &&
                                secenekCtrller.length < 10) {
                              setLocal(() {
                                secenekCtrller.add(TextEditingController());
                              });
                            }
                          },
                        ),
                      ),
                      if (secenekCtrller.length > 2)
                        IconButton(
                          icon: Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: t.ikincilMetin,
                          ),
                          onPressed: () {
                            setLocal(() {
                              final c = secenekCtrller.removeAt(i);
                              c.dispose();
                            });
                          },
                        ),
                    ],
                  ),
                ),
              ],
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: t.anaVurgu,
                title: Text(
                  context.metinler.allowMultipleAnswers,
                  style: TextStyle(color: t.anaMetin, fontSize: 14),
                ),
                value: cokluSecimMi,
                onChanged: (v) => setLocal(() => cokluSecimMi = v),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: t.anaVurgu,
                  foregroundColor: t.vurguUstuMetin,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final secenekler = secenekCtrller
                      .map((e) => e.text.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                  if (soruCtrl.text.trim().isEmpty || secenekler.length < 2) {
                    return;
                  }
                  Navigator.of(ctx).pop((
                    soru: soruCtrl.text.trim(),
                    secenekler: secenekler,
                    cokluSecimMi: cokluSecimMi,
                  ));
                },
                icon: const Icon(LucideIcons.send, size: 16),
                label: Text(context.metinler.sendPoll),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  soruCtrl.dispose();
  for (final c in secenekCtrller) {
    c.dispose();
  }
  return sonuc;
}

/// WhatsApp tarzı Etkinlik oluşturma sayfası.
Future<({String baslik, String aciklama, String konum, DateTime zaman})?>
    etkinlikDiyaloguAc(BuildContext context) async {
  final t = context.tokenlar;
  final baslikCtrl = TextEditingController();
  final aciklamaCtrl = TextEditingController();
  final konumCtrl = TextEditingController();
  var seciliZaman = DateTime.now().add(const Duration(hours: 2));

  final sonuc = await showModalBottomSheet<
      ({String baslik, String aciklama, String konum, DateTime zaman})>(
    context: context,
    isScrollControlled: true,
    backgroundColor: t.yuzey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    context.metinler.createEventTitle,
                    style: TextStyle(
                      color: t.anaMetin,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(LucideIcons.x, color: t.ikincilMetin, size: 20),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _diyalogAlani(baslikCtrl, context.metinler.eventNameHint, t),
              const SizedBox(height: 8),
              _diyalogAlani(
                aciklamaCtrl,
                context.metinler.descriptionOptionalHint,
                t,
                enCokSatir: 2,
              ),
              const SizedBox(height: 8),
              _diyalogAlani(konumCtrl, context.metinler.locationOrVenueHint, t),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: t.inceKenarlik),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  final tarih = await showDatePicker(
                    context: ctx,
                    initialDate: seciliZaman,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (tarih == null || !ctx.mounted) return;
                  final saat = await showTimePicker(
                    context: ctx,
                    initialTime: TimeOfDay.fromDateTime(seciliZaman),
                  );
                  if (saat == null) return;
                  setLocal(() {
                    seciliZaman = DateTime(
                      tarih.year,
                      tarih.month,
                      tarih.day,
                      saat.hour,
                      saat.minute,
                    );
                  });
                },
                icon: Icon(LucideIcons.calendar, size: 16, color: t.anaVurgu),
                label: Text(
                  '${seciliZaman.day}.${seciliZaman.month}.${seciliZaman.year} • '
                  '${seciliZaman.hour.toString().padLeft(2, '0')}:'
                  '${seciliZaman.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(color: t.anaMetin, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: t.anaVurgu,
                  foregroundColor: t.vurguUstuMetin,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (baslikCtrl.text.trim().isEmpty) return;
                  Navigator.of(ctx).pop((
                    baslik: baslikCtrl.text.trim(),
                    aciklama: aciklamaCtrl.text.trim(),
                    konum: konumCtrl.text.trim(),
                    zaman: seciliZaman,
                  ));
                },
                icon: const Icon(LucideIcons.send, size: 16),
                label: Text(context.metinler.sendEvent),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  baslikCtrl.dispose();
  aciklamaCtrl.dispose();
  konumCtrl.dispose();
  return sonuc;
}

Widget _diyalogAlani(
  TextEditingController ctrl,
  String ipucu,
  UygulamaRenkTokenlari t, {
  ValueChanged<String>? degistiginde,
  int enCokSatir = 1,
}) {
  return TextField(
    controller: ctrl,
    maxLines: enCokSatir,
    onChanged: degistiginde,
    style: TextStyle(color: t.anaMetin, fontSize: 13),
    decoration: InputDecoration(
      hintText: ipucu,
      hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 12),
      filled: true,
      fillColor: t.yukseltilmisYuzey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
