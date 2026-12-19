import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/dosya_kasasi/veri/dosya_kasasi_deposu.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 10 — Evrensel Serbest `#Etiketli` & Yıldızlı Oda Dosya Kasası.
class DosyaKasasiEkrani extends ConsumerStatefulWidget {
  /// [DosyaKasasiEkrani] oluşturur.
  const DosyaKasasiEkrani({required this.odaId, super.key});

  final String odaId;

  @override
  ConsumerState<DosyaKasasiEkrani> createState() => _DosyaKasasiEkraniState();
}

class _DosyaKasasiEkraniState extends ConsumerState<DosyaKasasiEkrani> {
  int _sekme = 0; // 0: Belgeler, 1: Medya, 2: Bağlantılar
  bool _sadeceYildizli = false;
  List<KasaDosyaKaydi> _dosyalar = const [];
  bool _yukleniyor = true;
  String? _acilanEkId;
  double? _indirmeYuzdesi;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    setState(() => _yukleniyor = true);
    final sonuc = await ref.read(dosyaKasasiDeposuProvider).odaDosyalariniGetir(
          odaId: widget.odaId,
          sadeceYildizlilar: _sadeceYildizli,
        );
    if (!mounted) return;
    setState(() {
      _yukleniyor = false;
      if (sonuc case Basarili<List<KasaDosyaKaydi>>(:final veri)) {
        _dosyalar = veri;
      }
    });
  }

  List<KasaDosyaKaydi> get _filtreliDosyalar {
    return switch (_sekme) {
      1 => _dosyalar
          .where(
            (d) =>
                d.mimeTipi.startsWith('image/') ||
                d.mimeTipi.startsWith('video/') ||
                d.mimeTipi.startsWith('audio/'),
          )
          .toList(),
      2 => _dosyalar
          .where(
            (d) =>
                !d.mimeTipi.startsWith('image/') &&
                !d.mimeTipi.startsWith('video/') &&
                !d.mimeTipi.startsWith('audio/'),
          )
          .toList(),
      _ => _dosyalar,
    };
  }

  Future<void> _dosyaAc(KasaDosyaKaydi d) async {
    if (_acilanEkId != null) return;
    setState(() {
      _acilanEkId = d.id;
      _indirmeYuzdesi = 0.0;
    });
    final sonuc = await ref
        .read(dosyaIndirmeVeAcmaProvider)
        .indirVeYereldeAc(
          odaId: d.odaId,
          depolamaKovasi: d.depolamaKovasi,
          depolamaYolu: d.depolamaYolu,
          dosyaAdi: d.dosyaAdi,
          ilerlemeBildir: (y) {
            if (mounted) setState(() => _indirmeYuzdesi = y);
          },
        );
    if (!mounted) return;
    setState(() {
      _acilanEkId = null;
      _indirmeYuzdesi = null;
    });
    if (sonuc case Basarisiz<String>(:final hata)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(hata.kullaniciMesaji)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;
    final sekmeler = [m.filterAll, m.tabMedia, m.tabDocs];
    final gorunenler = _filtreliDosyalar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(m.fileVaultTitle, style: const TextStyle(fontSize: 16)),
        actions: [
          IconButton(
            icon: Icon(
              LucideIcons.star,
              size: 19,
              color: _sadeceYildizli ? t.rozetVurgu : t.ikincilMetin,
            ),
            tooltip: 'Sadece Yıldızlılar',
            onPressed: () {
              setState(() => _sadeceYildizli = !_sadeceYildizli);
              _yukle();
            },
          ),
        ],
      ),
      govde: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: t.yuzey,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: t.inceKenarlik),
              ),
              child: Row(
                children: [
                  for (var i = 0; i < sekmeler.length; i++)
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _sekme = i),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: _sekme == i ? t.anaVurgu : Colors.transparent,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            sekmeler[i],
                            style: TextStyle(
                              color: _sekme == i
                                  ? t.vurguUstuMetin
                                  : t.ikincilMetin,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _yukleniyor
                  ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
                  : gorunenler.isEmpty
                      ? Center(
                          child: CamKart(
                            cocuk: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  LucideIcons.folderOpen,
                                  size: 32,
                                  color: t.ikincilMetin,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Bu kasada henüz paylaşılan dosya yok',
                                  style: TextStyle(
                                    color: t.anaMetin,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: gorunenler.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 8),
                          itemBuilder: (_, i) {
                            final d = gorunenler[i];
                            final mb =
                                (d.boyutBayt / (1024 * 1024)).toStringAsFixed(2);
                            return InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () => _dosyaAc(d),
                              child: CamKart(
                              icBosluk: const EdgeInsets.all(12),
                              cocuk: Row(
                                children: [
                                  _acilanEkId == d.id
                                      ? SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            value: (_indirmeYuzdesi ?? 0) > 0
                                                ? _indirmeYuzdesi
                                                : null,
                                            strokeWidth: 2.2,
                                            color: t.anaVurgu,
                                          ),
                                        )
                                      : Icon(
                                          LucideIcons.fileText,
                                          color: t.anaVurgu,
                                          size: 22,
                                        ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          d.dosyaAdi,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: t.anaMetin,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Wrap(
                                          spacing: 6,
                                          children: [
                                            Text(
                                              '$mb MB',
                                              style: TextStyle(
                                                color: t.ikincilMetin,
                                                fontSize: 11,
                                              ),
                                            ),
                                            for (final tag in d.etiketler)
                                              EtiketRozeti(
                                                metin: tag,
                                                kucukMu: true,
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      LucideIcons.star,
                                      size: 18,
                                      color: d.yildizliMi
                                          ? t.rozetVurgu
                                          : t.ikincilMetin,
                                    ),
                                    onPressed: () async {
                                      await ref
                                          .read(dosyaKasasiDeposuProvider)
                                          .yildizDurumunuGuncelle(
                                            ekId: d.id,
                                            yildizliMi: !d.yildizliMi,
                                          );
                                      await _yukle();
                                    },
                                  ),
                                ],
                              ),
                            ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
