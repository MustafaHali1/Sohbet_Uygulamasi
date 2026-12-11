import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// `+` Ekleme Menüsü'nden seçilebilen zengin içerik aksiyonları.
enum EklemeAksiyonu { dosyaYukle, anketOlustur, kontrolListesi, etkinlik, cizim }

/// Sohbet odası `+` butonuna basıldığında açılan zengin ekleme menüsü.
Future<EklemeAksiyonu?> eklemeMenusuSheetAc(BuildContext context) {
  final t = context.tokenlar;
  const secenekler = <(EklemeAksiyonu, String, String, IconData)>[
    (
      EklemeAksiyonu.dosyaYukle,
      'Dosya Yükle (TUS 50 MB)',
      'PDF, ZIP, kod veya görsel paylaş',
      LucideIcons.fileUp,
    ),
    (
      EklemeAksiyonu.anketOlustur,
      'Anket & Quiz',
      'Oylama veya doğru cevaplı mini test',
      LucideIcons.barChart2,
    ),
    (
      EklemeAksiyonu.kontrolListesi,
      'Ortak Kontrol Listesi',
      'Herkesin canlı tikleyebileceği görevler',
      LucideIcons.listChecks,
    ),
    (
      EklemeAksiyonu.etkinlik,
      'Etkinlik & RSVP',
      'Tarih, konum ve katılım durumu kartı',
      LucideIcons.calendarDays,
    ),
    (
      EklemeAksiyonu.cizim,
      'Çizim Tahtası (Doodle)',
      'Hızlı kroki çiz ve odaya gönder',
      LucideIcons.penTool,
    ),
  ];

  return showModalBottomSheet<EklemeAksiyonu>(
    context: context,
    backgroundColor: t.yuzey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Odaya İçerik Ekle',
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            for (final (aksiyon, baslik, alt, ikon) in secenekler)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: t.anaVurgu.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(ikon, size: 18, color: t.anaVurgu),
                ),
                title: Text(
                  baslik,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  alt,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                ),
                onTap: () => Navigator.of(ctx).pop(aksiyon),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Anket / Quiz oluşturma diyaloğu.
Future<({String soru, List<String> secenekler, bool quizMi})?>
    anketOlusturmaDiyaloguAc(BuildContext context) async {
  final t = context.tokenlar;
  final soruCtrl = TextEditingController();
  final sec1 = TextEditingController();
  final sec2 = TextEditingController();
  final sec3 = TextEditingController();
  var quizMi = false;

  final sonuc = await showDialog<({String soru, List<String> secenekler, bool quizMi})>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) => AlertDialog(
        backgroundColor: t.yuzey,
        title: Text('Anket / Quiz Oluştur', style: TextStyle(color: t.anaMetin)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _diyalogAlani(soruCtrl, 'Soru', t),
              const SizedBox(height: 8),
              _diyalogAlani(sec1, 'Seçenek 1 (Quiz için doğru cevap)', t),
              const SizedBox(height: 8),
              _diyalogAlani(sec2, 'Seçenek 2', t),
              const SizedBox(height: 8),
              _diyalogAlani(sec3, 'Seçenek 3 (İsteğe bağlı)', t),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: t.anaVurgu,
                title: Text('Quiz Modu', style: TextStyle(color: t.anaMetin, fontSize: 13)),
                value: quizMi,
                onChanged: (v) => setLocal(() => quizMi = v),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
            onPressed: () {
              final secenekler = [sec1.text, sec2.text, sec3.text]
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
              if (soruCtrl.text.trim().isEmpty || secenekler.length < 2) return;
              Navigator.of(ctx).pop((
                soru: soruCtrl.text.trim(),
                secenekler: secenekler,
                quizMi: quizMi,
              ));
            },
            child: const Text('Paylaş'),
          ),
        ],
      ),
    ),
  );
  soruCtrl.dispose();
  sec1.dispose();
  sec2.dispose();
  sec3.dispose();
  return sonuc;
}

/// Ortak Kontrol Listesi oluşturma diyaloğu.
Future<({String baslik, List<String> maddeler})?>
    kontrolListesiDiyaloguAc(BuildContext context) async {
  final t = context.tokenlar;
  final baslikCtrl = TextEditingController();
  final maddelerCtrl = TextEditingController();

  final sonuc = await showDialog<({String baslik, List<String> maddeler})>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: t.yuzey,
      title: Text('Ortak Kontrol Listesi', style: TextStyle(color: t.anaMetin)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _diyalogAlani(baslikCtrl, 'Liste başlığı (ör. Teslim Görevleri)', t),
          const SizedBox(height: 10),
          TextField(
            controller: maddelerCtrl,
            maxLines: 4,
            style: TextStyle(color: t.anaMetin, fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Her satıra bir madde yazın...',
              hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 12),
              filled: true,
              fillColor: t.yukseltilmisYuzey,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
          onPressed: () {
            final maddeler = maddelerCtrl.text
                .split('\n')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList();
            if (baslikCtrl.text.trim().isEmpty || maddeler.isEmpty) return;
            Navigator.of(ctx).pop((
              baslik: baslikCtrl.text.trim(),
              maddeler: maddeler,
            ));
          },
          child: const Text('Oluştur'),
        ),
      ],
    ),
  );
  baslikCtrl.dispose();
  maddelerCtrl.dispose();
  return sonuc;
}

/// Etkinlik & RSVP oluşturma diyaloğu.
Future<({String baslik, String konum, DateTime zaman})?>
    etkinlikDiyaloguAc(BuildContext context) async {
  final t = context.tokenlar;
  final baslikCtrl = TextEditingController();
  final konumCtrl = TextEditingController();
  var seciliZaman = DateTime.now().add(const Duration(hours: 2));

  final sonuc = await showDialog<({String baslik, String konum, DateTime zaman})>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) => AlertDialog(
        backgroundColor: t.yuzey,
        title: Text('Etkinlik & RSVP', style: TextStyle(color: t.anaMetin)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _diyalogAlani(baslikCtrl, 'Etkinlik başlığı', t),
            const SizedBox(height: 8),
            _diyalogAlani(konumCtrl, 'Konum veya bağlantı (isteğe bağlı)', t),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () async {
                final tarih = await showDatePicker(
                  context: ctx,
                  initialDate: seciliZaman,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 180)),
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
              icon: Icon(LucideIcons.calendar, size: 15, color: t.anaVurgu),
              label: Text(
                '${seciliZaman.day}.${seciliZaman.month}.${seciliZaman.year} '
                '${seciliZaman.hour.toString().padLeft(2, '0')}:'
                '${seciliZaman.minute.toString().padLeft(2, '0')}',
                style: TextStyle(color: t.anaMetin),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
            onPressed: () {
              if (baslikCtrl.text.trim().isEmpty) return;
              Navigator.of(ctx).pop((
                baslik: baslikCtrl.text.trim(),
                konum: konumCtrl.text.trim(),
                zaman: seciliZaman,
              ));
            },
            child: const Text('Paylaş'),
          ),
        ],
      ),
    ),
  );
  baslikCtrl.dispose();
  konumCtrl.dispose();
  return sonuc;
}

Widget _diyalogAlani(
  TextEditingController ctrl,
  String ipucu,
  UygulamaRenkTokenlari t,
) {
  return TextField(
    controller: ctrl,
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
