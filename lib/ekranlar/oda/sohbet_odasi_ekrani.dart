import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/r2_dosya_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/ses_ve_video_notu_motoru.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/onay_penceresi.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/canli_durum_bari.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/cizim_tahtasi_sayfasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/dairesel_video_notu_sayfasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/ekleme_menusu_sheet.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/gonderim_secenekleri_sheet.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/kamera_cekimi_sayfasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/medya_gonderim_onizleme_sheet.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/sesli_mesaj_bilesenleri.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/yuzen_mesaj_bulutu.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/zengin_mesaj_balonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/veri/realtime_oda_yoneticisi.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 8A / 8B / 8C — Zengin Sohbet Odası Ekranı (`/rooms/:roomId`).
///
/// Canlı Presence durum barı, Dürtme (Nudge), Sesli Mesaj (40-bar dalga formu),
/// Dairesel Video Notu, 6 MB TUS Dosya Yükleme, Markdown/Kod Bloğu, Etkileşim
/// Kartları (Anket/Quiz, Kontrol Listesi, Etkinlik, Çizim) ve Özel Gönderim
/// Seçeneklerinin tamamını birleştirir.
class SohbetOdasiEkrani extends ConsumerStatefulWidget {
  /// [SohbetOdasiEkrani] oluşturur.
  const SohbetOdasiEkrani({required this.odaId, super.key});

  /// Açılan sohbet odasının UUID kimliği.
  final String odaId;

  @override
  ConsumerState<SohbetOdasiEkrani> createState() => _SohbetOdasiEkraniState();
}

class _SohbetOdasiEkraniState extends ConsumerState<SohbetOdasiEkrani> {
  final _mesajDenetleyici = TextEditingController();
  final _mesajOdak = FocusNode();
  final _listeKaydirici = ScrollController();
  final _sesMotoru = SesliMesajKayitMotoru();
  final Map<String, GlobalKey> _mesajKeyleri = {};
  String? _vurgulananMesajId;

  OdaModeli? _odaBilgisi;
  Map<String, OdaUyesiModeli> _uyeHaritasi = const {};
  Map<String, int> _altTartismaSayilari = const {};
  Map<String, MesajTikDurumu> _tikHaritasi = const {};
  Timer? _tikYenilemeZamanlayici;
  bool _tikYenileniyor = false;
  MesajModeli? _yanitlananMesaj;
  MesajModeli? _seciliMesaj;
  int _sabitIndeks = 0;
  final Map<String, List<String>> _mesajTepkileri = {};
  List<Map<String, dynamic>> _aktifUyeler = const [];
  String _benimDurumum = 'Müsait';
  bool _sesKaydediyor = false;
  double? _yuklemeIlerlemesi;
  bool _yuklemeIptal = false;
  String _yuklenenDosyaAdi = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(_odayiBaslat);
  }

  Future<void> _odayiBaslat() async {
    final bildirim = ref.read(bildirimServisiProvider);
    bildirim.aktifOdaId = widget.odaId;
    unawaited(bildirim.odaBildirimleriniTemizle(widget.odaId));
    final sohbetDepo = ref.read(sohbetDeposuProvider);
    unawaited(sohbetDepo.sonMesajlariYenile(widget.odaId));
    unawaited(ref.read(odaDeposuProvider).odayiOkunduIsaretle(widget.odaId));
    unawaited(sohbetDepo.odayiOkudumIsaretle(widget.odaId).then((_) => _tikDurumlariniYenile()));

    final detay = await ref.read(odaDeposuProvider).odaDetayiGetir(widget.odaId);
    final uyelerSonuc =
        await ref.read(odaDeposuProvider).odaUyeleriniGetir(widget.odaId);
    final altSayilar = await ref
        .read(sohbetDeposuProvider)
        .altTartismaSayilariniGetir(widget.odaId);
    final tikler = await sohbetDepo.odaTikOzetiniGetir(widget.odaId);
    if (mounted) {
      setState(() {
        if (detay case Basarili<OdaModeli>(:final veri)) _odaBilgisi = veri;
        if (uyelerSonuc case Basarili<List<OdaUyesiModeli>>(:final veri)) {
          _uyeHaritasi = {for (final u in veri) u.kullaniciId: u};
        }
        _altTartismaSayilari = altSayilar;
        _tikHaritasi = tikler;
      });
    }

    final uid = ref.read(supabaseIstemciProvider).auth.currentUser?.id;
    if (uid != null && mounted) {
      ref.read(realtimeOdaYoneticisiProvider).odayaBaglan(
            odaId: widget.odaId,
            kullaniciId: uid,
            yeniMesajGeldi: (satir) {
              final kokId = satir['thread_root_id'] as String?;
              if (kokId != null && mounted) {
                setState(() {
                  _altTartismaSayilari = {
                    ..._altTartismaSayilari,
                    kokId: (_altTartismaSayilari[kokId] ?? 0) + 1,
                  };
                });
              }
              unawaited(
                sohbetDepo.sunucuMesajiniYereleKaydet(satir),
              );
              if (satir['sender_id'] != uid) {
                unawaited(sohbetDepo.odayiOkudumIsaretle(widget.odaId));
                _tikDurumlariniPlanla();
              } else {
                unawaited(_tikDurumlariniYenile());
              }
            },
            tikGuncellendi: _tikDurumlariniPlanla,
            durtmeGeldi: (_) => _bilgiGoster(context.metinler.nudgeReceivedMsg),
            presenceGuncellendi: (uyeler) {
              if (mounted) setState(() => _aktifUyeler = uyeler);
            },
          );
    }
  }

  void _tikDurumlariniPlanla() {
    _tikYenilemeZamanlayici?.cancel();
    _tikYenilemeZamanlayici = Timer(
      const Duration(milliseconds: 250),
      _tikDurumlariniYenile,
    );
  }

  Future<void> _tikDurumlariniYenile() async {
    if (_tikYenileniyor) return;
    _tikYenileniyor = true;
    try {
      final guncel = await ref
          .read(sohbetDeposuProvider)
          .odaTikOzetiniGetir(widget.odaId);
      if (mounted) {
        setState(() => _tikHaritasi = guncel);
      }
    } finally {
      _tikYenileniyor = false;
    }
  }

  @override
  void dispose() {
    _tikYenilemeZamanlayici?.cancel();
    ref.read(bildirimServisiProvider).aktifOdaId = null;
    unawaited(ref.read(odaDeposuProvider).odayiOkunduIsaretle(widget.odaId));
    _mesajDenetleyici.dispose();
    _mesajOdak.dispose();
    _listeKaydirici.dispose();
    unawaited(_sesMotoru.kapat());
    super.dispose();
  }

  String get _uid =>
      ref.read(supabaseIstemciProvider).auth.currentUser?.id ?? 'yerel';

  Future<void> _mesajGonder([GonderimSecimi secim = const GonderimSecimi()]) async {
    final metinler = context.metinler;
    final metin = _mesajDenetleyici.text.trim();
    if (metin.isEmpty) return;

    _mesajDenetleyici.clear();
    final yanitId = _yanitlananMesaj?.sunucuId;
    setState(() => _yanitlananMesaj = null);

    await ref.read(sohbetDeposuProvider).metinMesajiGonder(
          odaId: widget.odaId,
          gonderenId: _uid,
          icerik: metin,
          yanitlananId: yanitId,
          efekt: secim.efekt,
          spoilerMi: secim.spoilerMi,
          sessizMi: secim.sessizMi,
          zamanlanmisTarih: secim.zamanlanmisTarih,
        );
    if (secim.zamanlanmisTarih != null) {
      _bilgiGoster(metinler.messageScheduledMsg);
    }
  }

  Future<void> _sesKaydiBaslat() async {
    final baslat = await _sesMotoru.kaydiBaslat(azamiSureDoldu: _sesKaydiBitir);
    if (baslat case Basarisiz<void>(:final hata)) {
      _bilgiGoster(hata.kullaniciMesaji);
      return;
    }
    setState(() => _sesKaydediyor = true);
    unawaited(
      ref.read(realtimeOdaYoneticisiProvider).aktiviteBildir(
            kullaniciId: _uid,
            aktivite: CanliAktivite.sesKaydediyor,
            durumMetni: _benimDurumum,
          ),
    );
  }

  Future<void> _sesKaydiBitir() async {
    final metinler = context.metinler;
    setState(() => _sesKaydediyor = false);
    final cikti = await _sesMotoru.kaydiBitir();
    if (cikti case Basarisiz<SesliMesajKayitCiktisi>(:final hata)) {
      _bilgiGoster(hata.kullaniciMesaji);
      return;
    }
    final ses = (cikti as Basarili<SesliMesajKayitCiktisi>).veri;
    final yukleme = await _dosyayiBulutaYukle(
      File(ses.dosyaYolu),
      'ses_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );
    await ref.read(sohbetDeposuProvider).ozelMesajGonder(
      odaId: widget.odaId,
      gonderenId: _uid,
      tur: MesajTuru.sesliMesaj,
      icerik: metinler.voiceMessageLabel,
      ustveri: {
        'duration_ms': ses.sureMilisaniye,
        'waveform': ses.dalgaFormu,
        'local_path': ses.dosyaYolu,
        if (yukleme != null) ...{
          'storage_path': yukleme.depolamaYolu,
          'storage_bucket': yukleme.depolamaKovasi,
        },
      },
    );
  }

  Future<void> _videoNotuAc() async {
    final sonuc = await DaireselVideoNotuSayfasi.ac(context);
    if (sonuc == null || !mounted) return;
    final yukleme = await _dosyayiBulutaYukle(
      File(sonuc.dosyaYolu),
      'video_${DateTime.now().millisecondsSinceEpoch}.mp4',
    );
    await ref.read(sohbetDeposuProvider).ozelMesajGonder(
      odaId: widget.odaId,
      gonderenId: _uid,
      tur: MesajTuru.goruntuluMesaj,
      icerik: 'Dairesel video notu',
      ustveri: {
        'duration_sec': sonuc.sureSaniye,
        'local_path': sonuc.dosyaYolu,
        if (yukleme != null) ...{
          'storage_path': yukleme.depolamaYolu,
          'storage_bucket': yukleme.depolamaKovasi,
        },
      },
    );
  }

  Future<void> _eklemeMenusunuAc() async {
    final aksiyon = await eklemeMenusuSheetAc(context);
    if (aksiyon == null || !mounted) return;
    final etkilesim = ref.read(etkilesimDeposuProvider);

    switch (aksiyon) {
      case EklemeAksiyonu.fotoSec:
        final secim = await ImagePicker().pickImage(source: ImageSource.gallery);
        if (secim == null || !mounted) return;
        await _medyaSecimVeGonder([
          SecilenMedyaOgeleri(
            dosyaYolu: secim.path,
            dosyaAdi: p.basename(secim.path),
            dosyaBoyut: File(secim.path).existsSync()
                ? File(secim.path).lengthSync()
                : 0,
            videoMu: false,
          ),
        ]);
      case EklemeAksiyonu.videoSec:
        final secim = await ImagePicker().pickVideo(source: ImageSource.gallery);
        if (secim == null || !mounted) return;
        await _medyaSecimVeGonder([
          SecilenMedyaOgeleri(
            dosyaYolu: secim.path,
            dosyaAdi: p.basename(secim.path),
            dosyaBoyut: File(secim.path).existsSync()
                ? File(secim.path).lengthSync()
                : 0,
            videoMu: true,
          ),
        ]);
      case EklemeAksiyonu.kamera:
        final cekim = await KameraCekimiSayfasi.ac(context);
        if (cekim == null || !mounted) return;
        final dosya = File(cekim.dosyaYolu);
        final ad = cekim.videoMu
            ? 'video_${DateTime.now().millisecondsSinceEpoch}.mp4'
            : 'foto_${DateTime.now().millisecondsSinceEpoch}.jpg';
        await _medyaSecimVeGonder([
          SecilenMedyaOgeleri(
            dosyaYolu: cekim.dosyaYolu,
            dosyaAdi: ad,
            dosyaBoyut: dosya.existsSync() ? dosya.lengthSync() : 0,
            videoMu: cekim.videoMu,
          ),
        ]);
      case EklemeAksiyonu.dosyaYukle:
        final secim = await FilePicker.platform.pickFiles();
        final dosyaBilgisi = secim?.files.firstOrNull;
        if (dosyaBilgisi?.path == null) return;
        final dosya = File(dosyaBilgisi!.path!);
        final yukleme = await _dosyayiBulutaYukle(dosya, dosyaBilgisi.name);
        if (yukleme == null) return;
        await ref.read(sohbetDeposuProvider).ozelMesajGonder(
          odaId: widget.odaId,
          gonderenId: _uid,
          tur: MesajTuru.dosya,
          icerik: dosyaBilgisi.name,
          ustveri: {
            'file_name': dosyaBilgisi.name,
            'file_size': dosyaBilgisi.size,
            'storage_path': yukleme.depolamaYolu,
            'storage_bucket': yukleme.depolamaKovasi,
          },
        );
        // Dosyayı Dosya Kasası (message_attachments) tablosuna da kaydet
        final sonMesajId = await ref
            .read(sohbetDeposuProvider)
            .sonGonderilenMesajIdGetir(odaId: widget.odaId, gonderenId: _uid);
        if (sonMesajId != null) {
          await ref.read(dosyaKasasiDeposuProvider).ekKaydet(
                mesajId: sonMesajId,
                odaId: widget.odaId,
                depolamaKovasi: yukleme.depolamaKovasi,
                depolamaYolu: yukleme.depolamaYolu,
                dosyaAdi: dosyaBilgisi.name,
                mimeTipi: dosyaBilgisi.extension?.toLowerCase() == 'pdf'
                    ? 'application/pdf'
                    : dosyaBilgisi.extension?.toLowerCase() == 'apk'
                        ? 'application/vnd.android.package-archive'
                        : (['png', 'jpg', 'jpeg', 'webp'].contains(
                                dosyaBilgisi.extension?.toLowerCase(),
                              )
                            ? 'image/${dosyaBilgisi.extension!.toLowerCase()}'
                            : 'application/octet-stream'),
                boyutBayt: dosyaBilgisi.size,
              );
        }
      case EklemeAksiyonu.anketOlustur:
        final veri = await anketOlusturmaDiyaloguAc(context);
        if (veri == null) return;
        await etkilesim.anketOlustur(
          odaId: widget.odaId,
          soru: veri.soru,
          secenekler: veri.secenekler,
          cokluSecimMi: veri.cokluSecimMi,
        );
        await ref.read(sohbetDeposuProvider).sonMesajlariYenile(widget.odaId);
      case EklemeAksiyonu.etkinlik:
        final veri = await etkinlikDiyaloguAc(context);
        if (veri == null) return;
        await etkilesim.etkinlikOlustur(
          odaId: widget.odaId,
          baslik: veri.baslik,
          baslangicZamani: veri.zaman,
          konum: veri.konum,
          aciklama: veri.aciklama,
        );
        await ref.read(sohbetDeposuProvider).sonMesajlariYenile(widget.odaId);
      case EklemeAksiyonu.cizim:
        final metinler = context.metinler;
        final cizimSonuc = await CizimTahtasiSayfasi.ac(context);
        if (cizimSonuc == null || !mounted) return;
        final seffafMi = cizimSonuc.startsWith('SEFFAF|');
        final pngYolu = seffafMi ? cizimSonuc.substring(7) : cizimSonuc;
        final ad = 'cizim_${DateTime.now().millisecondsSinceEpoch}.png';
        final yukleme = await _dosyayiBulutaYukle(File(pngYolu), ad);
        await ref.read(sohbetDeposuProvider).ozelMesajGonder(
          odaId: widget.odaId,
          gonderenId: _uid,
          tur: MesajTuru.cizim,
          icerik: metinler.drawingShared,
          ustveri: {
            'local_path': pngYolu,
            'transparent_doodle': seffafMi,
            if (yukleme != null) ...{
              'storage_path': yukleme.depolamaYolu,
              'storage_bucket': yukleme.depolamaKovasi,
            },
          },
        );
    }
  }

  Future<void> _medyaSecimVeGonder(List<SecilenMedyaOgeleri> ogeler) async {
    final secim = await MedyaGonderimOnizlemeSheet.ac(
      context,
      medyalar: ogeler,
    );
    if (secim == null || !mounted) return;
    final metinler = context.metinler;

    for (var i = 0; i < secim.medyalar.length; i++) {
      final oge = secim.medyalar[i];
      if (!mounted) return;
      final yukleme =
          await _dosyayiBulutaYukle(File(oge.dosyaYolu), oge.dosyaAdi);
      if (yukleme == null || !mounted) continue;

      final varsayilanEtiket =
          oge.videoMu ? metinler.videoLabel : metinler.photoLabel;
      final altyazi =
          i == secim.medyalar.length - 1 && secim.altyazi.isNotEmpty
              ? secim.altyazi
              : varsayilanEtiket;

      await ref.read(sohbetDeposuProvider).ozelMesajGonder(
        odaId: widget.odaId,
        gonderenId: _uid,
        tur: MesajTuru.medya,
        icerik: altyazi,
        ustveri: {
          'media_kind': oge.videoMu ? 'video' : 'image',
          'file_name': oge.dosyaAdi,
          'file_size': oge.dosyaBoyut,
          if (oge.sureSaniye > 0) 'duration_sec': oge.sureSaniye,
          'local_path': oge.dosyaYolu,
          'view_once': secim.tekSeferlikMi,
          'storage_path': yukleme.depolamaYolu,
          'storage_bucket': yukleme.depolamaKovasi,
        },
      );

      if (!secim.tekSeferlikMi) {
        final sonMesajId = await ref
            .read(sohbetDeposuProvider)
            .sonGonderilenMesajIdGetir(odaId: widget.odaId, gonderenId: _uid);
        if (sonMesajId != null) {
          final uzanti = oge.dosyaAdi.split('.').last.toLowerCase();
          await ref.read(dosyaKasasiDeposuProvider).ekKaydet(
                mesajId: sonMesajId,
                odaId: widget.odaId,
                depolamaKovasi: yukleme.depolamaKovasi,
                depolamaYolu: yukleme.depolamaYolu,
                dosyaAdi: oge.dosyaAdi,
                mimeTipi: oge.videoMu
                    ? 'video/${uzanti == 'mov' ? 'quicktime' : 'mp4'}'
                    : 'image/${uzanti == 'png' ? 'png' : 'jpeg'}',
                boyutBayt: oge.dosyaBoyut,
              );
        }
      }
    }
  }

  Future<DosyaYuklemeSonucu?> _dosyayiBulutaYukle(
    File dosya,
    String dosyaAdi,
  ) async {
    final depolamaYolu =
        '${widget.odaId}/$_uid/${DateTime.now().millisecondsSinceEpoch}_$dosyaAdi';

    setState(() {
      _yuklemeIlerlemesi = 0.01;
      _yuklemeIptal = false;
      _yuklenenDosyaAdi = dosyaAdi;
    });

    final sonuc = await ref.read(r2DosyaServisiProvider).dosyaYukle(
          dosya: dosya,
          dosyaAdi: dosyaAdi,
          odaId: widget.odaId,
          depolamaYolu: depolamaYolu,
          ilerlemeBildir: (y) {
            if (mounted) setState(() => _yuklemeIlerlemesi = y);
          },
          iptalEdildiMi: () => _yuklemeIptal,
        );

    if (mounted) setState(() => _yuklemeIlerlemesi = null);

    return switch (sonuc) {
      Basarili<DosyaYuklemeSonucu>(:final veri) => veri,
      Basarisiz<DosyaYuklemeSonucu>(:final hata) => () {
          _bilgiGoster(hata.kullaniciMesaji);
          return null;
        }(),
    };
  }

  Future<void> _aksiyonIsle(MesajModeli mesaj, MesajAksiyonu aksiyon) async {
    final metinler = context.metinler;
    final sunucuId = mesaj.sunucuId;
    final depo = ref.read(sohbetDeposuProvider);

    switch (aksiyon) {
      case MesajAksiyonu.yanitla:
        if (mesaj.silinmeZamani != null || mesaj.tur == MesajTuru.sistem) {
          return;
        }
        setState(() => _yanitlananMesaj = mesaj);
        _mesajOdak.requestFocus();
      case MesajAksiyonu.altTartisma:
        if (sunucuId != null) {
          unawaited(context.push('/rooms/${widget.odaId}/thread/$sunucuId'));
        }
      case MesajAksiyonu.banaHatirlat:
        if (sunucuId != null) {
          await depo.hatirlaticiKur(
            odaId: widget.odaId,
            sunucuMesajId: sunucuId,
            hatirlatmaZamani: DateTime.now().add(const Duration(hours: 1)),
          );
          _bilgiGoster(metinler.reminderSet1HourMsg);
        }
      case MesajAksiyonu.sabitle:
        if (sunucuId != null) {
          await depo.mesajSabitle(
            sunucuMesajId: sunucuId,
            sabitliMi: !mesaj.sabitliMi,
          );
          await depo.sonMesajlariYenile(widget.odaId);
          _bilgiGoster(
            mesaj.sabitliMi
                ? metinler.messageUnpinnedMsg
                : metinler.pinnedMessageTitle,
          );
        }
      case MesajAksiyonu.sil:
        if (sunucuId != null) {
          await _mesajSilSecenekleriniAc(mesaj, sunucuId);
        }
      case MesajAksiyonu.duzenle:
        if (sunucuId != null) await _duzenlemeDiyaloguAc(sunucuId, mesaj.icerik ?? '');
      case MesajAksiyonu.bilgi:
        if (sunucuId != null) await _mesajBilgisiAc(sunucuId);
      case MesajAksiyonu.yildizla:
        if (sunucuId != null) {
          await depo.mesajYildizla(sunucuMesajId: sunucuId);
          _bilgiGoster(metinler.messageAddedToStarredMsg);
        }
      case MesajAksiyonu.ilet:
        await _iletmeModaliniAc(mesaj);
    }
  }

  Future<void> _mesajSilSecenekleriniAc(
    MesajModeli mesaj,
    String sunucuId,
  ) async {
    final t = context.tokenlar;
    final metinler = context.metinler;
    final benimMesajimMi = mesaj.gonderenId == _uid;
    final herkestenSilinebilir = benimMesajimMi && mesaj.silinmeZamani == null;

    final secim = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.yuzey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: t.inceKenarlik),
        ),
        title: Text(
          metinler.chooseDeleteOptionTitle,
          style: TextStyle(
            color: t.anaMetin,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        contentPadding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (herkestenSilinebilir)
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: Icon(LucideIcons.trash2, color: t.hataKirmizi),
                title: Text(
                  metinler.deleteForEveryoneAction,
                  style: TextStyle(
                    color: t.hataKirmizi,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () => Navigator.of(ctx).pop('herkesten'),
              ),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              leading: Icon(LucideIcons.eyeOff, color: t.anaMetin),
              title: Text(
                metinler.deleteForMeAction,
                style: TextStyle(
                  color: t.anaMetin,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => Navigator.of(ctx).pop('benden'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              metinler.cancel,
              style: TextStyle(color: t.ikincilMetin),
            ),
          ),
        ],
      ),
    );
    if (secim == null || !mounted) return;

    final herkestenMi = secim == 'herkesten';
    final onay = await onayPenceresiAc(
      context,
      baslik: herkestenMi
          ? metinler.confirmDeleteMsgTitle
          : metinler.confirmDeleteForMeTitle,
      aciklama: herkestenMi
          ? metinler.confirmDeleteMsgBody
          : metinler.confirmDeleteForMeBody,
      onaylaMetni: metinler.deleteBtn,
      ikon: herkestenMi ? LucideIcons.trash2 : LucideIcons.eyeOff,
      tehlikeliMi: true,
    );
    if (!onay || !mounted) return;

    final sonuc = await ref.read(sohbetDeposuProvider).mesajSil(
          sunucuMesajId: sunucuId,
          herkestenSil: herkestenMi,
        );
    if (!mounted) return;
    if (sonuc case Basarisiz<void>(:final hata)) {
      _bilgiGoster(hata.kullaniciMesaji);
    }
  }

  Future<void> _iletmeModaliniAc(MesajModeli mesaj) async {
    final t = context.tokenlar;
    final metinler = context.metinler;
    final odalar =
        await ref.read(odaDeposuProvider).odalariIzle(arsivli: false).first;
    if (!mounted) return;
    final hedef = await showModalBottomSheet<OdaModeli>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView.builder(
          shrinkWrap: true,
          padding: const EdgeInsets.all(14),
          itemCount: odalar.length,
          itemBuilder: (_, i) {
            final o = odalar[i];
            return ListTile(
              leading: AvatarBileseni(ad: o.ad, yaricap: 18),
              title: Text(o.ad, style: TextStyle(color: t.anaMetin)),
              onTap: () => Navigator.of(ctx).pop(o),
            );
          },
        ),
      ),
    );
    if (hedef == null || !mounted) return;
    await ref.read(sohbetDeposuProvider).metinMesajiGonder(
          odaId: hedef.id,
          gonderenId: _uid,
          icerik: metinler.forwardedPrefix(
            mesaj.icerik ?? metinler.mediaFallbackLabel,
          ),
        );
    _bilgiGoster(metinler.messageForwardedToRoomMsg(hedef.ad));
  }

  Future<void> _duzenlemeDiyaloguAc(String sunucuId, String eskiMetin) async {
    final t = context.tokenlar;
    final ctrl = TextEditingController(text: eskiMetin);
    final yeni = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.yuzey,
        title: Text(
          context.metinler.editMessage,
          style: TextStyle(color: t.anaMetin),
        ),
        content: TextField(
          controller: ctrl,
          style: TextStyle(color: t.anaMetin),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(context.metinler.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: Text(context.metinler.save),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (yeni != null && yeni.isNotEmpty) {
      await ref
          .read(sohbetDeposuProvider)
          .mesajDuzenle(sunucuMesajId: sunucuId, yeniIcerik: yeni);
    }
  }

  Future<void> _mesajBilgisiAc(String sunucuMesajId) async {
    final t = context.tokenlar;
    final detaylar = await ref
        .read(sohbetDeposuProvider)
        .mesajTikDetayiniGetir(sunucuMesajId);
    if (!mounted) return;

    final okuyanlar = detaylar.where((d) => d.okunduTarihi != null).toList();
    final iletilenler = detaylar
        .where((d) => d.okunduTarihi == null && d.iletildiTarihi != null)
        .toList();
    final bekleyenler = detaylar
        .where((d) => d.okunduTarihi == null && d.iletildiTarihi == null)
        .toList();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.metinler.messageInfo,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                if (detaylar.isEmpty)
                  Text(
                    context.metinler.noDeliveryInfoYet,
                    style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                  )
                else ...[
                  _tikDetayGrubu(
                    t: t,
                    baslik: context.metinler.readByCount(okuyanlar.length),
                    ikon: LucideIcons.checkCheck,
                    ikonRenk: t.okunduMavi,
                    kisiler: okuyanlar,
                    tarihSec: (d) => d.okunduTarihi,
                  ),
                  _tikDetayGrubu(
                    t: t,
                    baslik: context.metinler.deliveredToCount(iletilenler.length),
                    ikon: LucideIcons.checkCheck,
                    ikonRenk: t.ikincilMetin,
                    kisiler: iletilenler,
                    tarihSec: (d) => d.iletildiTarihi,
                  ),
                  _tikDetayGrubu(
                    t: t,
                    baslik: context.metinler.pendingDeliveryCount(bekleyenler.length),
                    ikon: LucideIcons.check,
                    ikonRenk: t.ikincilMetin,
                    kisiler: bekleyenler,
                    tarihSec: (_) => null,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tikDetayGrubu({
    required UygulamaRenkTokenlari t,
    required String baslik,
    required IconData ikon,
    required Color ikonRenk,
    required List<MesajTikDetayi> kisiler,
    required DateTime? Function(MesajTikDetayi) tarihSec,
  }) {
    if (kisiler.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, size: 15, color: ikonRenk),
              const SizedBox(width: 6),
              Text(
                baslik,
                style: TextStyle(
                  color: t.ikincilMetin,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final k in kisiler)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      k.gorunenAd,
                      style: TextStyle(color: t.anaMetin, fontSize: 14),
                    ),
                  ),
                  if (tarihSec(k) != null)
                    Text(
                      TarihBicimleyici.tamTarihSaat(tarihSec(k)!),
                      style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _bilgiGoster(String metin) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(metin)));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    // Realtime autoDispose kanalını ekran açık kaldığı sürece canlı tutar!
    ref.watch(realtimeOdaYoneticisiProvider);
    final mesajAkisi =
        ref.watch(sohbetDeposuProvider).mesajlariIzle(widget.odaId);
    final odaAdi = _odaBilgisi?.tur == OdaTuru.kayitliMesajlar
        ? context.metinler.savedMessages
        : (_odaBilgisi?.ad ?? context.metinler.chatRoomFallback);

    return PopScope(
      canPop: _seciliMesaj == null && context.canPop(),
      onPopInvokedWithResult: (popped, _) {
        if (!popped) {
          if (_seciliMesaj != null) {
            setState(() => _seciliMesaj = null);
          } else {
            context.go(UygulamaRotalari.anaSayfa);
          }
        }
      },
      child: UygulamaIskeleti(
        ustBar: _seciliMesaj != null
            ? _secimUstBari(t, _seciliMesaj!)
            : AppBar(
          backgroundColor: t.yuzey,
          foregroundColor: t.anaMetin,
          elevation: 0,
          leading: IconButton(
            icon: Icon(LucideIcons.arrowLeft, size: 20, color: t.anaMetin),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(UygulamaRotalari.anaSayfa);
              }
            },
          ),
          title: GestureDetector(
            onTap: () => context.push('/rooms/${widget.odaId}/info'),
            child: Builder(
              builder: (context) {
                final dmMi = _odaBilgisi?.tur == OdaTuru.birebir;
                final karsiId = dmMi
                    ? _uyeHaritasi.keys.firstWhere(
                        (id) => id != _uid,
                        orElse: () => '',
                      )
                    : '';
                final genelCevrimici = karsiId.isNotEmpty &&
                    (ref.watch(cevrimiciKullanicilarProvider).value ??
                            const <String>{})
                        .contains(karsiId);
                final dmCevrimici = dmMi && genelCevrimici;

                return Row(
                  children: [
                    AvatarBileseni(
                      ad: odaAdi,
                      fotoUrl: _odaBilgisi?.avatarUrl,
                      yaricap: 17,
                      cevrimiciMi: dmCevrimici,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            odaAdi,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            _odaBilgisi?.tur == OdaTuru.kayitliMesajlar
                                ? context.metinler.selfChatSubtitle
                                : dmCevrimici
                                    ? context.metinler.onlineStatus
                                    : (_odaBilgisi != null
                                        ? context.metinler.levelAndStreak(
                                            _odaBilgisi!.seviye,
                                            _odaBilgisi!.seriSayaci,
                                          )
                                        : context.metinler.roomInfoTitle),
                            style: TextStyle(
                              color: dmCevrimici
                                  ? t.cevrimiciYesil
                                  : t.ikincilMetin,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(LucideIcons.folderArchive, size: 20, color: t.anaMetin),
              tooltip: context.metinler.fileVaultTitle,
              onPressed: () => context.push('/rooms/${widget.odaId}/vault'),
            ),
          ],
        ),
        govde: Column(
        children: [
          if (_odaBilgisi?.tur != OdaTuru.kayitliMesajlar)
            CanliDurumBari(
            aktifUyeler: _aktifUyeler,
            benimKimligim: _uid,
            benimDurumum: _benimDurumum,
            durumSecildi: (d) {
              setState(() => _benimDurumum = d);
              unawaited(
                ref.read(realtimeOdaYoneticisiProvider).aktiviteBildir(
                      kullaniciId: _uid,
                      aktivite: CanliAktivite.bosta,
                      durumMetni: d,
                    ),
              );
            },
            uyeDurtuldu: (hedefId) async {
              final metinler = context.metinler;
              final s = await ref
                  .read(realtimeOdaYoneticisiProvider)
                  .uyeyiDurt(
                    odaId: widget.odaId,
                    gonderenId: _uid,
                    hedefKullaniciId: hedefId,
                  );
              if (s case Basarisiz<void>(:final hata)) {
                _bilgiGoster(hata.kullaniciMesaji);
              } else {
                _bilgiGoster(metinler.nudgeSentMsg);
              }
            },
          ),
          if (_yuklemeIlerlemesi != null) _yuklemeCubugu(t),
          Expanded(
            child: StreamBuilder<List<MesajModeli>>(
              stream: mesajAkisi,
              builder: (context, anlik) {
                final mesajlar = anlik.data ?? const [];
                final sabitler = mesajlar
                    .where((m) => m.sabitliMi && m.silinmeZamani == null)
                    .toList();

                return Column(
                  children: [
                    if (sabitler.isNotEmpty) _sabitlenenMesajSeridi(t, sabitler),
                    Expanded(
                      child: mesajlar.isEmpty
                          ? Center(
                              child: Text(
                                context.metinler.startChatPrompt,
                                style: TextStyle(
                                  color: t.ikincilMetin,
                                  fontSize: 13,
                                ),
                              ),
                            )
                          : ListView.builder(
                              controller: _listeKaydirici,
                              reverse: true,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              itemCount: mesajlar.length,
                              itemBuilder: (context, i) {
                                final m = mesajlar[i];
                                final mesajHaritasi = {
                                  for (final x in mesajlar)
                                    if (x.sunucuId != null) x.sunucuId!: x,
                                };
                                final indeksHaritasi = {
                                  for (var k = 0; k < mesajlar.length; k++)
                                    if (mesajlar[k].sunucuId != null)
                                      mesajlar[k].sunucuId!: k,
                                };
                                final uye = _uyeHaritasi[m.gonderenId];
                                final isimGoster =
                                    _odaBilgisi?.tur != OdaTuru.birebir &&
                                        _odaBilgisi?.tur !=
                                            OdaTuru.kayitliMesajlar;
                                final sunucuId = m.sunucuId;
                                final yanitlanan = m.yanitlananId != null
                                    ? mesajHaritasi[m.yanitlananId!]
                                    : null;
                                final altSayi = sunucuId != null
                                    ? (_altTartismaSayilari[sunucuId] ?? 0)
                                    : 0;
                                final seciliMi =
                                    _seciliMesaj?.istemciMesajId ==
                                        m.istemciMesajId;
                                final balonKey = sunucuId != null
                                    ? _mesajKeyleri.putIfAbsent(
                                        sunucuId,
                                        GlobalKey.new,
                                      )
                                    : null;
                                return KeyedSubtree(
                                  key: balonKey,
                                  child: ZenginMesajBalonu(
                                    key: ValueKey(m.istemciMesajId),
                                    mesaj: m,
                                    bendenMi: m.gonderenId == _uid,
                                    tikDurumu: _odaBilgisi?.tur ==
                                            OdaTuru.kayitliMesajlar
                                        ? (m.senkronDurumu ==
                                                SenkronDurumu.senkronize
                                            ? MesajTikDurumu.okundu
                                            : null)
                                        : (sunucuId != null
                                            ? _tikHaritasi[sunucuId]
                                            : null),
                                    gonderenAdi:
                                        isimGoster ? uye?.gorunenAd : null,
                                    gonderenAvatarUrl:
                                        isimGoster ? uye?.avatarUrl : null,
                                    gonderenEtiketi:
                                        isimGoster ? uye?.etiketMetni : null,
                                    gonderenEtiketRenkHex:
                                        isimGoster ? uye?.etiketRenkHex : null,
                                    yanitlananMesaj: yanitlanan,
                                    yanitlananGonderenAdi: yanitlanan != null
                                        ? _mesajGonderenAdi(yanitlanan)
                                        : null,
                                    yanitla: m.silinmeZamani == null &&
                                            m.tur != MesajTuru.sistem
                                        ? () {
                                            setState(
                                              () => _yanitlananMesaj = m,
                                            );
                                            _mesajOdak.requestFocus();
                                          }
                                        : null,
                                    yanitlananaGit: m.yanitlananId != null &&
                                            indeksHaritasi
                                                .containsKey(m.yanitlananId)
                                        ? () => _mesajaAtla(
                                              m.yanitlananId!,
                                              indeksHaritasi[m.yanitlananId!]!,
                                            )
                                        : null,
                                    vurguluMu: sunucuId != null &&
                                        _vurgulananMesajId == sunucuId,
                                  altTartismaSayisi: altSayi,
                                  altTartismaAc: sunucuId != null &&
                                          (_odaBilgisi?.altTartismaAcikMi ??
                                              true)
                                      ? () async {
                                          await context.push(
                                            '/rooms/${widget.odaId}/thread/$sunucuId',
                                          );
                                          if (mounted) {
                                            final guncel = await ref
                                                .read(sohbetDeposuProvider)
                                                .altTartismaSayilariniGetir(
                                                  widget.odaId,
                                                );
                                            if (mounted) {
                                              setState(
                                                () => _altTartismaSayilari =
                                                    guncel,
                                              );
                                            }
                                          }
                                        }
                                      : null,
                                  seciliMi: seciliMi,
                                  secimIptal: () =>
                                      setState(() => _seciliMesaj = null),
                                  tepkiler:
                                      _mesajTepkileri[m.istemciMesajId] ??
                                          const [],
                                  tepkiSecildi: (emoji) {
                                    setState(() {
                                      final liste = List<String>.from(
                                        _mesajTepkileri[m.istemciMesajId] ??
                                            const [],
                                      );
                                      if (!liste.contains(emoji)) {
                                        liste.add(emoji);
                                      }
                                      _mesajTepkileri[m.istemciMesajId] = liste;
                                      _seciliMesaj = null;
                                    });
                                    if (m.sunucuId != null) {
                                      ref
                                          .read(sohbetDeposuProvider)
                                          .tepkiDegistir(
                                            sunucuMesajId: m.sunucuId!,
                                            emoji: emoji,
                                            ekle: true,
                                          );
                                    }
                                  },
                                  uzunBasildi: () =>
                                      setState(() => _seciliMesaj = m),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (_yanitlananMesaj != null) _yanitSeridi(t),
          if ((_odaBilgisi?.duyuruModuMu ?? false) &&
              _uyeHaritasi[_uid]?.rol == OdaRolu.uye)
            SafeArea(
              top: false,
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: t.yuzey,
                  border: Border(top: BorderSide(color: t.inceKenarlik)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.megaphone,
                      size: 16,
                      color: t.ikincilMetin,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        context.metinler.announcementOnlyBanner,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else if (_sesKaydediyor)
            SesliMesajKayitCubugu(
              iptalEdildi: () async {
                setState(() => _sesKaydediyor = false);
                await _sesMotoru.kaydiIptalEt();
              },
              duraklatildi: () => unawaited(_sesMotoru.kaydiDuraklat()),
              devamEttirildi: () => unawaited(_sesMotoru.kaydiDevamEttir()),
              tamamlandi: _sesKaydiBitir,
            )
          else
            _girisCubugu(t),
        ],
      ),
    ),
    );
  }

  PreferredSizeWidget _secimUstBari(
    UygulamaRenkTokenlari t,
    MesajModeli mesaj,
  ) {
    return AppBar(
      backgroundColor: t.yuzey,
      foregroundColor: t.anaMetin,
      elevation: 0,
      leading: IconButton(
        icon: Icon(LucideIcons.arrowLeft, size: 20, color: t.anaMetin),
        onPressed: () => setState(() => _seciliMesaj = null),
      ),
      title: Text(
        '1',
        style: TextStyle(
          color: t.anaMetin,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(LucideIcons.reply, size: 20, color: t.anaMetin),
          tooltip: context.metinler.reply,
          onPressed: () {
            setState(() => _seciliMesaj = null);
            _aksiyonIsle(mesaj, MesajAksiyonu.yanitla);
          },
        ),
        IconButton(
          icon: Icon(LucideIcons.star, size: 20, color: t.anaMetin),
          tooltip: context.metinler.star,
          onPressed: () {
            setState(() => _seciliMesaj = null);
            _aksiyonIsle(mesaj, MesajAksiyonu.yildizla);
          },
        ),
        IconButton(
          icon: Icon(LucideIcons.forward, size: 20, color: t.anaMetin),
          tooltip: context.metinler.forward,
          onPressed: () {
            setState(() => _seciliMesaj = null);
            _aksiyonIsle(mesaj, MesajAksiyonu.ilet);
          },
        ),
        IconButton(
          icon: Icon(LucideIcons.trash2, size: 20, color: t.anaMetin),
          tooltip: context.metinler.delete,
          onPressed: () {
            setState(() => _seciliMesaj = null);
            _aksiyonIsle(mesaj, MesajAksiyonu.sil);
          },
        ),
        PopupMenuButton<MesajAksiyonu>(
          icon: Icon(LucideIcons.ellipsisVertical, size: 20, color: t.anaMetin),
          color: t.yuzey,
          onSelected: (a) {
            setState(() => _seciliMesaj = null);
            _aksiyonIsle(mesaj, a);
          },
          itemBuilder: (_) => [
            if (_odaBilgisi?.altTartismaAcikMi ?? true)
              PopupMenuItem(
                value: MesajAksiyonu.altTartisma,
                child: Text(
                  context.metinler.thread,
                  style: TextStyle(color: t.anaMetin),
                ),
              ),
            PopupMenuItem(
              value: MesajAksiyonu.banaHatirlat,
              child: Text(
                context.metinler.remindMe,
                style: TextStyle(color: t.anaMetin),
              ),
            ),
            PopupMenuItem(
              value: MesajAksiyonu.sabitle,
              child: Text(
                mesaj.sabitliMi
                    ? context.metinler.unpin
                    : context.metinler.pin,
                style: TextStyle(color: t.anaMetin),
              ),
            ),
            if (mesaj.gonderenId == _uid && mesaj.tur == MesajTuru.metin)
              PopupMenuItem(
                value: MesajAksiyonu.duzenle,
                child: Text(
                  context.metinler.edit,
                  style: TextStyle(color: t.anaMetin),
                ),
              ),
            if (mesaj.gonderenId == _uid && mesaj.sunucuId != null)
              PopupMenuItem(
                value: MesajAksiyonu.bilgi,
                child: Text(
                  context.metinler.messageInfo,
                  style: TextStyle(color: t.anaMetin),
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// WhatsApp tarzı sohbet tepesinde sabitlenen mesaj şeridi.
  Widget _sabitlenenMesajSeridi(
    UygulamaRenkTokenlari t,
    List<MesajModeli> sabitler,
  ) {
    final indeks = _sabitIndeks % sabitler.length;
    final aktif = sabitler[indeks];

    return GestureDetector(
      onTap: sabitler.length > 1
          ? () => setState(() => _sabitIndeks = (indeks + 1) % sabitler.length)
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: t.yuzey.withValues(alpha: 0.96),
          border: Border(bottom: BorderSide(color: t.inceKenarlik)),
        ),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 30,
              decoration: BoxDecoration(
                color: t.anaVurgu,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Icon(LucideIcons.pin, size: 15, color: t.anaVurgu),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sabitler.length > 1
                        ? '${context.metinler.pinnedMessageTitle} (${indeks + 1}/${sabitler.length})'
                        : context.metinler.pinnedMessageTitle,
                    style: TextStyle(
                      color: t.anaVurgu,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    aktif.icerik ?? context.metinler.pinnedContentFallback,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.anaMetin, fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(LucideIcons.x, size: 16, color: t.ikincilMetin),
              tooltip: context.metinler.unpin,
              onPressed: () => _aksiyonIsle(aktif, MesajAksiyonu.sabitle),
            ),
          ],
        ),
      ),
    );
  }

  Widget _yuklemeCubugu(UygulamaRenkTokenlari t) {
    final yuzde = ((_yuklemeIlerlemesi ?? 0) * 100).round();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      color: t.yukseltilmisYuzey,
      child: Row(
        children: [
          Icon(LucideIcons.uploadCloud, size: 16, color: t.anaVurgu),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_yuklenenDosyaAdi • %$yuzde',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: t.anaMetin, fontSize: 11),
                ),
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: _yuklemeIlerlemesi,
                  color: t.anaVurgu,
                  backgroundColor: t.inceKenarlik,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(LucideIcons.x, size: 16, color: t.hataKirmizi),
            onPressed: () => setState(() => _yuklemeIptal = true),
          ),
        ],
      ),
    );
  }

  Future<void> _mesajaAtla(String sunucuId, int hedefIndex) async {
    setState(() => _vurgulananMesajId = sunucuId);
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted && _vurgulananMesajId == sunucuId) {
        setState(() => _vurgulananMesajId = null);
      }
    });
    final ctx = _mesajKeyleri[sunucuId]?.currentContext;
    if (ctx != null) {
      await Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 280),
        alignment: 0.5,
      );
      return;
    }
    if (_listeKaydirici.hasClients) {
      final hedefOfset = (hedefIndex * 76.0).clamp(
        0.0,
        _listeKaydirici.position.maxScrollExtent,
      );
      await _listeKaydirici.animateTo(
        hedefOfset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _mesajGonderenAdi(MesajModeli m) {
    return _uyeHaritasi[m.gonderenId]?.gorunenAd ?? _odaBilgisi?.ad ?? '';
  }

  Widget _yanitSeridi(UygulamaRenkTokenlari t) {
    final hedef = _yanitlananMesaj;
    if (hedef == null) return const SizedBox.shrink();
    final gonderen = _mesajGonderenAdi(hedef);
    final ozet = mesajYanitOzetMetni(context, hedef);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      decoration: BoxDecoration(
        color: t.yuzey,
        border: Border(top: BorderSide(color: t.inceKenarlik)),
      ),
      child: Row(
        children: [
          Container(
            width: 3.5,
            height: 34,
            decoration: BoxDecoration(
              color: t.anaVurgu,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (gonderen.isNotEmpty)
                  Text(
                    gonderen,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: t.anaVurgu,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                Text(
                  ozet,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(LucideIcons.x, size: 16, color: t.ikincilMetin),
            onPressed: () => setState(() => _yanitlananMesaj = null),
          ),
        ],
      ),
    );
  }

  Widget _girisCubugu(UygulamaRenkTokenlari t) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 8, 10, 8),
        decoration: BoxDecoration(
          color: t.yuzey,
          border: Border(top: BorderSide(color: t.inceKenarlik)),
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(LucideIcons.plus, size: 20, color: t.ikincilMetin),
              tooltip: context.metinler.addContentToRoom,
              onPressed: _eklemeMenusunuAc,
            ),
            Expanded(
              child: TextField(
                controller: _mesajDenetleyici,
                focusNode: _mesajOdak,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
                onChanged: (_) {
                  unawaited(
                    ref.read(realtimeOdaYoneticisiProvider).aktiviteBildir(
                          kullaniciId: _uid,
                          aktivite: CanliAktivite.yaziyor,
                          durumMetni: _benimDurumum,
                        ),
                  );
                },
                decoration: InputDecoration(
                  hintText: context.metinler.messageHint,
                  hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 13),
                  border: InputBorder.none,
                  isDense: true,
                ),
                onSubmitted: (_) => _mesajGonder(),
              ),
            ),
            IconButton(
              icon: Icon(LucideIcons.video, size: 19, color: t.ikincilMetin),
              tooltip: 'Dairesel Video Notu',
              onPressed: _videoNotuAc,
            ),
            IconButton(
              icon: Icon(LucideIcons.mic, size: 19, color: t.ikincilMetin),
              tooltip: 'Sesli Mesaj Kaydet',
              onPressed: _sesKaydiBaslat,
            ),
            GestureDetector(
              onTap: _mesajGonder,
              onLongPress: () async {
                final secim = await gonderimSecenekleriSheetAc(context);
                if (secim != null) await _mesajGonder(secim);
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: t.anaVurgu,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  LucideIcons.send,
                  size: 18,
                  color: t.vurguUstuMetin,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
