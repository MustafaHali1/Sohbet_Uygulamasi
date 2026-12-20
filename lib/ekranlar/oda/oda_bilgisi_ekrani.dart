import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/onay_penceresi.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 11 — Profesyonel Oda Bilgisi & Yönetici Moderasyon Paneli.
///
/// Kurucu (`sahip`) ve Yöneticiler (`yonetici`):
/// - Grup adı, açıklaması ve grup fotoğrafı değiştirme,
/// - Üye ekleme, yönetici atama/alma, gruptan çıkarma, kişi etiketi düzenleme,
/// - Davet kodu yenileme, Duyuru Modu ve Süreli Mesajlar (24s / 7g / 30g),
/// - Kurucuya özel Grubu Silme; normal üyelere özel Odadan Ayrılma.
class OdaBilgisiEkrani extends ConsumerStatefulWidget {
  /// [OdaBilgisiEkrani] oluşturur.
  const OdaBilgisiEkrani({required this.odaId, super.key});

  final String odaId;

  @override
  ConsumerState<OdaBilgisiEkrani> createState() => _OdaBilgisiEkraniState();
}

class _OdaBilgisiEkraniState extends ConsumerState<OdaBilgisiEkrani> {
  OdaModeli? _oda;
  List<OdaUyesiModeli> _uyeler = const [];
  List<OdaRozetiModeli> _rozetler = const [];
  List<KatilimIstegiModeli> _katilimIstekleri = const [];
  String? _avatarImzaliUrl;
  bool _yukleniyor = true;
  bool _duyuruModu = false;
  bool _katilimOnayi = false;
  bool _altTartismaAcik = true;
  bool _herkeseAcik = false;
  String _kategori = 'genel';
  int _sureliMesajSaniye = 0;
  bool _odaMedyaGorunurlugu = false;
  String _sessizSecimi = 'acik';
  bool _karsiEngelliMi = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_verileriYukle);
  }

  Future<void> _verileriYukle() async {
    final depo = ref.read(odaDeposuProvider);
    final sonuclar = await Future.wait([
      depo.odaDetayiGetir(widget.odaId),
      depo.odaUyeleriniGetir(widget.odaId),
      depo.odaRozetleriniGetir(widget.odaId),
      depo.katilimIstekleriniGetir(widget.odaId),
    ]);

    String? imzaliAvatar;
    bool karsiEngelli = false;
    final yuklenenUyeler = sonuclar[1] is Basarili<List<OdaUyesiModeli>>
        ? (sonuclar[1] as Basarili<List<OdaUyesiModeli>>).veri
        : const <OdaUyesiModeli>[];
    if (sonuclar[0] case Basarili<OdaModeli>(:final veri)) {
      if (veri.tur == OdaTuru.birebir) {
        final uid = ref.read(supabaseIstemciProvider).auth.currentUser?.id;
        final karsi =
            yuklenenUyeler.where((u) => u.kullaniciId != uid).firstOrNull;
        if (karsi != null) {
          final engelSonuc = await ref
              .read(kimlikDeposuProvider)
              .kullaniciEngelliMi(karsi.kullaniciId);
          if (engelSonuc case Basarili<bool>(:final veri)) {
            karsiEngelli = veri;
          }
        }
      }
      final yol = veri.avatarUrl;
      if (yol != null && yol.isNotEmpty) {
        if (yol.startsWith('http')) {
          imzaliAvatar = yol;
        } else {
          final u =
              await ref.read(dosyaKasasiDeposuProvider).imzaliUrlUret(yol);
          if (u case Basarili<String>(:final veri)) imzaliAvatar = veri;
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _karsiEngelliMi = karsiEngelli;
      if (sonuclar[0] case Basarili<OdaModeli>(:final veri)) {
        _oda = veri;
        _duyuruModu = veri.duyuruModuMu;
        _katilimOnayi = veri.katilimOnayiGerekliMi;
        _altTartismaAcik = veri.altTartismaAcikMi;
        _herkeseAcik = veri.herkeseAcikMi;
        _kategori = OdaKategorileri.etiketler.containsKey(veri.kategori)
            ? veri.kategori
            : 'genel';
      }
      if (sonuclar[1] case Basarili<List<OdaUyesiModeli>>(:final veri)) {
        _uyeler = veri;
      }
      if (sonuclar[2] case Basarili<List<OdaRozetiModeli>>(:final veri)) {
        _rozetler = veri;
      }
      if (sonuclar[3] case Basarili<List<KatilimIstegiModeli>>(:final veri)) {
        _katilimIstekleri = veri;
      }
      _avatarImzaliUrl = imzaliAvatar;
      _yukleniyor = false;
    });
  }

  Future<void> _grupBilgisiDuzenle() async {
    final t = context.tokenlar;
    final adCtrl = TextEditingController(text: _oda?.ad ?? '');
    final aciklamaCtrl = TextEditingController(text: _oda?.aciklama ?? '');

    final kaydet = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.yuzey,
        title: Text(context.metinler.editGroupInfoTitle, style: TextStyle(color: t.anaMetin)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: adCtrl,
              maxLength: 50,
              style: TextStyle(color: t.anaMetin),
              decoration: InputDecoration(
                labelText: context.metinler.groupNameLabel,
                labelStyle: TextStyle(color: t.ikincilMetin),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: aciklamaCtrl,
              maxLines: 3,
              maxLength: 200,
              style: TextStyle(color: t.anaMetin),
              decoration: InputDecoration(
                labelText: context.metinler.groupDescLabel,
                labelStyle: TextStyle(color: t.ikincilMetin),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.metinler.cancelBtn),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.metinler.save),
          ),
        ],
      ),
    );

    if (kaydet == true && adCtrl.text.trim().isNotEmpty) {
      await ref.read(odaDeposuProvider).odaAyarlariniGuncelle(
            odaId: widget.odaId,
            ad: adCtrl.text,
            aciklama: aciklamaCtrl.text,
          );
      await _verileriYukle();
      if (mounted) _bilgi(context.metinler.groupInfoUpdatedMsg);
    }
    adCtrl.dispose();
    aciklamaCtrl.dispose();
  }

  Future<void> _grupFotografiSec() async {
    final t = context.tokenlar;
    final secim = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(LucideIcons.image, color: t.anaVurgu),
              title: Text(
                context.metinler.pickGroupPhotoFromGallery,
                style: TextStyle(color: t.anaMetin),
              ),
              onTap: () => Navigator.of(ctx).pop('sec'),
            ),
            if ((_oda?.avatarUrl ?? '').isNotEmpty)
              ListTile(
                leading: Icon(LucideIcons.trash2, color: t.hataKirmizi),
                title: Text(
                  context.metinler.removeGroupPhoto,
                  style: TextStyle(color: t.hataKirmizi),
                ),
                onTap: () => Navigator.of(ctx).pop('kaldir'),
              ),
          ],
        ),
      ),
    );
    if (secim == null || !mounted) return;

    if (secim == 'sec') {
      final dosyaSecim =
          await FilePicker.platform.pickFiles(type: FileType.image);
      final yol = dosyaSecim?.files.firstOrNull?.path;
      if (yol == null || !mounted) return;
      final sonuc = await ref.read(avatarYuklemeServisiProvider).odaAvatariYukle(
            odaId: widget.odaId,
            kaynakDosya: File(yol),
          );
      if (sonuc case Basarisiz<String>(:final hata)) {
        _bilgi(hata.kullaniciMesaji);
        return;
      }
      await ref.read(odaDeposuProvider).odalariSunucudanSenkronizeEt();
      await _verileriYukle();
      if (mounted) _bilgi(context.metinler.groupPhotoUpdatedMsg);
    } else if (secim == 'kaldir') {
      final onay = await onayPenceresiAc(
        context,
        baslik: context.metinler.confirmRemovePhotoTitle,
        aciklama: context.metinler.confirmRemovePhotoBody,
        ikon: LucideIcons.trash2,
        tehlikeliMi: true,
      );
      if (!onay || !mounted) return;
      await ref
          .read(avatarYuklemeServisiProvider)
          .odaAvatariniKaldir(widget.odaId);
      await ref.read(odaDeposuProvider).odalariSunucudanSenkronizeEt();
      await _verileriYukle();
      if (mounted) _bilgi(context.metinler.groupPhotoRemovedMsg);
    }
  }

  Future<void> _uyeEkleModaliniAc() async {
    final t = context.tokenlar;
    final aramaCtrl = TextEditingController();
    var sonuclar = <KullaniciProfili>[];

    await showModalBottomSheet<void>(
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
            18,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 18,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.metinler.addMemberToRoomTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: aramaCtrl,
                autofocus: true,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
                decoration: InputDecoration(
                  prefixIcon:
                      Icon(LucideIcons.search, size: 18, color: t.ikincilMetin),
                  hintText: context.metinler.searchPeopleHint,
                  hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 13),
                  filled: true,
                  fillColor: t.yukseltilmisYuzey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (q) async {
                  final r = await ref.read(odaDeposuProvider).kullaniciAra(q);
                  if (r case Basarili<List<KullaniciProfili>>(:final veri)) {
                    setLocal(() => sonuclar = veri);
                  }
                },
              ),
              const SizedBox(height: 10),
              if (sonuclar.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    context.metinler.searchMinCharsHint,
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                )
              else
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 240),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: sonuclar.length,
                    itemBuilder: (_, i) {
                      final k = sonuclar[i];
                      final zatenUye =
                          _uyeler.any((u) => u.kullaniciId == k.id);
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: AvatarBileseni(ad: k.gorunenAd, yaricap: 18),
                        title: Text(
                          k.gorunenAd,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          '@${k.kullaniciAdi}',
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                        trailing: zatenUye
                            ? Text(
                                context.metinler.roleMember,
                                style: TextStyle(
                                  color: t.ikincilMetin,
                                  fontSize: 12,
                                ),
                              )
                            : FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: t.anaVurgu,
                                  foregroundColor: t.vurguUstuMetin,
                                ),
                                onPressed: () async {
                                  final e = await ref
                                      .read(odaDeposuProvider)
                                      .odaUyesiEkle(
                                        odaId: widget.odaId,
                                        hedefKullaniciId: k.id,
                                      );
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  switch (e) {
                                    case Basarisiz<String>(:final hata):
                                      _bilgi(hata.kullaniciMesaji);
                                    case Basarili<String>(:final veri):
                                      await _verileriYukle();
                                      if (veri == 'invited') {
                                        if (mounted) {
                                          _bilgi(
                                            context.metinler.groupInviteSentMsg(
                                              k.gorunenAd,
                                            ),
                                          );
                                        }
                                      } else if (veri == 'already_member') {
                                        if (mounted) {
                                          _bilgi(
                                            context.metinler.alreadyRoomMemberMsg(
                                              k.gorunenAd,
                                            ),
                                          );
                                        }
                                      } else {
                                        if (mounted) {
                                          _bilgi(
                                            context.metinler.memberAddedMsg(
                                              k.gorunenAd,
                                            ),
                                          );
                                        }
                                      }
                                  }
                                },
                                child: Text(context.metinler.addBtn),
                              ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    aramaCtrl.dispose();
  }

  Future<void> _etiketDuzenle(OdaUyesiModeli uye) async {
    final t = context.tokenlar;
    final ctrl = TextEditingController(text: uye.etiketMetni ?? '');
    var seciliRenk = uye.etiketRenkHex ?? '#6366F1';
    const renkler = ['#6366F1', '#10B981', '#F59E0B', '#EF4444', '#38BDF8'];

    final kaydedildi = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: t.yuzey,
          title: Text(
            context.metinler.personTagTitle(uye.gorunenAd),
            style: TextStyle(color: t.anaMetin, fontSize: 16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                maxLength: 24,
                style: TextStyle(color: t.anaMetin),
                decoration: InputDecoration(
                  hintText: context.metinler.memberTagHint,
                  hintStyle: TextStyle(color: t.ikincilMetin),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final hex in renkler)
                    GestureDetector(
                      onTap: () => setLocal(() => seciliRenk = hex),
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: _hextenRenk(hex, t.anaVurgu),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: seciliRenk == hex
                                ? t.anaMetin
                                : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.metinler.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(context.metinler.save),
            ),
          ],
        ),
      ),
    );

    if (kaydedildi == true) {
      await ref.read(odaDeposuProvider).kisiEtiketiGuncelle(
            odaId: widget.odaId,
            hedefKullaniciId: uye.kullaniciId,
            etiketMetni: ctrl.text.trim().isEmpty ? null : ctrl.text.trim(),
            etiketRenkHex: seciliRenk,
          );
      await _verileriYukle();
    }
    ctrl.dispose();
  }

  Future<void> _gruptanAyrilModaliniAc({
    required bool sahipMi,
    required String? uid,
  }) async {
    final t = context.tokenlar;
    final digerUyeler =
        _uyeler.where((u) => u.kullaniciId != uid).toList();
    String? seciliYeniSahip = digerUyeler.isNotEmpty
        ? (digerUyeler
                .where((u) => u.rol == OdaRolu.yonetici)
                .firstOrNull
                ?.kullaniciId ??
            digerUyeler.first.kullaniciId)
        : null;
    var sessizAyril = false;

    final onay = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: t.yuzey,
          title: Text(
            sahipMi && digerUyeler.isNotEmpty
                ? context.metinler.transferAndLeaveGroupTitle
                : context.metinler.leaveGroupTitle,
            style: TextStyle(color: t.anaMetin, fontSize: 16),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  digerUyeler.isEmpty
                      ? context.metinler.leaveLastMemberWarning
                      : (sahipMi
                          ? context.metinler.selectNewOwnerBeforeLeave
                          : context.metinler.confirmLeaveGroup),
                  style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                ),
                if (sahipMi && digerUyeler.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final u in digerUyeler)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        seciliYeniSahip == u.kullaniciId
                            ? LucideIcons.circleDot
                            : LucideIcons.circle,
                        size: 18,
                        color: seciliYeniSahip == u.kullaniciId
                            ? t.anaVurgu
                            : t.ikincilMetin,
                      ),
                      title: Text(
                        u.gorunenAd,
                        style: TextStyle(color: t.anaMetin, fontSize: 13),
                      ),
                      subtitle: Text(
                        '@${u.kullaniciAdi} • ${_rolMetni(u.rol)}',
                        style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                      ),
                      onTap: () =>
                          setLocal(() => seciliYeniSahip = u.kullaniciId),
                    ),
                ],
                if (digerUyeler.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    activeColor: t.anaVurgu,
                    title: Text(
                      context.metinler.leaveSilentlyLabel,
                      style: TextStyle(color: t.anaMetin, fontSize: 12),
                    ),
                    value: sessizAyril,
                    onChanged: (v) =>
                        setLocal(() => sessizAyril = v ?? false),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.metinler.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: t.hataKirmizi),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(
                sahipMi && digerUyeler.isNotEmpty
                    ? context.metinler.transferAndLeave
                    : context.metinler.leaveBtn,
              ),
            ),
          ],
        ),
      ),
    );

    if (onay != true || !mounted) return;
    final sonuc = await ref.read(odaDeposuProvider).odadanAyril(
          odaId: widget.odaId,
          yeniSahipId: sahipMi ? seciliYeniSahip : null,
          sessizMi: sessizAyril,
        );
    if (!mounted) return;
    switch (sonuc) {
      case Basarili<String>():
        context.go(UygulamaRotalari.anaSayfa);
      case Basarisiz<String>(:final hata):
        _bilgi(hata.kullaniciMesaji);
    }
  }

  void _bilgi(String metin) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(metin)));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final oda = _oda;
    final uid = ref.watch(supabaseIstemciProvider).auth.currentUser?.id;
    final benimUyelik =
        _uyeler.where((u) => u.kullaniciId == uid).firstOrNull;
    final grupMu = oda?.tur == OdaTuru.grup;
    final dmMi = oda?.tur == OdaTuru.birebir;
    final karsiKisi = dmMi
        ? _uyeler.where((u) => u.kullaniciId != uid).firstOrNull
        : null;
    final sahipMi = grupMu && benimUyelik?.rol == OdaRolu.sahip;
    final yoneticiMi =
        grupMu && (sahipMi || benimUyelik?.rol == OdaRolu.yonetici);

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          context.metinler.roomInfoTitle,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          if (yoneticiMi)
            IconButton(
              icon: Icon(LucideIcons.pencil, size: 19, color: t.anaMetin),
              tooltip: context.metinler.editGroupInfoTitle,
              onPressed: _grupBilgisiDuzenle,
            ),
        ],
      ),
      govde: _yukleniyor
          ? const Center(child: CircularProgressIndicator())
          : dmMi
              ? _dmKisiBilgisiGovdesi(t, oda, karsiKisi)
              : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CamKart(
                  cocuk: Column(
                    children: [
                      GestureDetector(
                        onTap: yoneticiMi ? _grupFotografiSec : null,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            AvatarBileseni(
                              ad: oda?.ad ?? context.metinler.chatRoomFallback,
                              fotoUrl: _avatarImzaliUrl ?? oda?.avatarUrl,
                              yaricap: 36,
                            ),
                            if (yoneticiMi)
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: t.anaVurgu,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  LucideIcons.camera,
                                  size: 13,
                                  color: t.vurguUstuMetin,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        oda?.ad ?? context.metinler.chatRoomFallback,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if ((oda?.aciklama ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          oda!.aciklama,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          EtiketRozeti(
                            metin: context.metinler.streakDaysBadge(
                              oda?.seriSayaci ?? 0,
                            ),
                            renk: t.rozetVurgu,
                            ikon: LucideIcons.flame,
                          ),
                          EtiketRozeti(
                            metin: context.metinler.levelXpBadge(
                              oda?.seviye ?? 1,
                              oda?.xpPuani ?? 0,
                            ),
                            renk: t.ikincilVurgu,
                            ikon: LucideIcons.award,
                          ),
                          for (final r in _rozetler)
                            EtiketRozeti(
                              metin: r.baslik,
                              renk: t.cevrimiciYesil,
                              ikon: LucideIcons.trophy,
                            ),
                        ],
                      ),
                      if (oda?.davetKodu case final davetKodu?
                          when grupMu && davetKodu.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: davetKodu));
                            _bilgi(context.metinler.inviteCodeCopiedMsg(davetKodu));
                          },
                          icon: Icon(
                            LucideIcons.copy,
                            size: 15,
                            color: t.anaVurgu,
                          ),
                          label: Text(
                            context.metinler.inviteCodeLabel(davetKodu),
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (yoneticiMi && _katilimIstekleri.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  CamKart(
                    cocuk: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.metinler.pendingJoinRequestsTitle(
                            _katilimIstekleri.length,
                          ),
                          style: TextStyle(
                            color: t.anaMetin,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        for (final istek in _katilimIstekleri)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: AvatarBileseni(
                              ad: istek.gorunenAd,
                              yaricap: 18,
                            ),
                            title: Text(
                              istek.gorunenAd,
                              style: TextStyle(
                                color: t.anaMetin,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '@${istek.kullaniciAdi}',
                              style: TextStyle(
                                color: t.ikincilMetin,
                                fontSize: 12,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: context.metinler.reject,
                                  icon: Icon(
                                    LucideIcons.x,
                                    size: 18,
                                    color: t.hataKirmizi,
                                  ),
                                  onPressed: () async {
                                    final metinler = context.metinler;
                                    await ref
                                        .read(odaDeposuProvider)
                                        .katilimIsteginiYanitla(
                                          istekId: istek.id,
                                          onayla: false,
                                        );
                                    await _verileriYukle();
                                    if (mounted) {
                                      _bilgi(metinler.requestRejectedMsg);
                                    }
                                  },
                                ),
                                IconButton(
                                  tooltip: context.metinler.approve,
                                  icon: Icon(
                                    LucideIcons.check,
                                    size: 19,
                                    color: t.cevrimiciYesil,
                                  ),
                                  onPressed: () async {
                                    final metinler = context.metinler;
                                    await ref
                                        .read(odaDeposuProvider)
                                        .katilimIsteginiYanitla(
                                          istekId: istek.id,
                                          onayla: true,
                                        );
                                    await _verileriYukle();
                                    if (mounted) {
                                      _bilgi(
                                        metinler.memberAcceptedMsg(
                                          istek.gorunenAd,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                CamKart(
                  cocuk: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            context.metinler.membersCount(_uyeler.length),
                            style: TextStyle(
                              color: t.anaMetin,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          if (yoneticiMi)
                            TextButton.icon(
                              onPressed: _uyeEkleModaliniAc,
                              icon: Icon(
                                LucideIcons.userPlus,
                                size: 15,
                                color: t.anaVurgu,
                              ),
                              label: Text(
                                context.metinler.addMemberBtn,
                                style: TextStyle(
                                  color: t.anaVurgu,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final u in _uyeler)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: AvatarBileseni(
                            ad: u.gorunenAd,
                            fotoUrl: u.avatarUrl,
                            yaricap: 19,
                          ),
                          title: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  u.gorunenAd,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: t.anaMetin,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if ((u.etiketMetni ?? '').isNotEmpty) ...[
                                const SizedBox(width: 6),
                                EtiketRozeti(
                                  metin: u.etiketMetni!,
                                  renk: _hextenRenk(
                                    u.etiketRenkHex,
                                    t.anaVurgu,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          subtitle: Text(
                            '@${u.kullaniciAdi} • ${_rolMetni(u.rol)}',
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          trailing: yoneticiMi
                              ? PopupMenuButton<String>(
                                  icon: Icon(
                                    LucideIcons.ellipsisVertical,
                                    size: 18,
                                    color: t.ikincilMetin,
                                  ),
                                  color: t.yuzey,
                                  onSelected: (secim) async {
                                    final depo = ref.read(odaDeposuProvider);
                                    final metinler = context.metinler;
                                    if (secim == 'etiket') {
                                      await _etiketDuzenle(u);
                                    } else if (secim == 'yonetici') {
                                      final yoneticiMiSuAn =
                                          u.rol == OdaRolu.yonetici;
                                      final onay = await onayPenceresiAc(
                                        context,
                                        baslik: metinler.confirmAdminChangeTitle,
                                        aciklama: yoneticiMiSuAn
                                            ? metinler.confirmRemoveAdminBody(
                                                u.gorunenAd,
                                              )
                                            : metinler.confirmMakeAdminBody(
                                                u.gorunenAd,
                                              ),
                                        ikon: LucideIcons.shieldCheck,
                                      );
                                      if (!onay) return;
                                      await depo.uyeRolunuGuncelle(
                                        odaId: widget.odaId,
                                        hedefKullaniciId: u.kullaniciId,
                                        yeniRol: yoneticiMiSuAn
                                            ? OdaRolu.uye
                                            : OdaRolu.yonetici,
                                      );
                                      await _verileriYukle();
                                    } else if (secim == 'cikar') {
                                      final onay = await onayPenceresiAc(
                                        context,
                                        baslik:
                                            metinler.confirmRemoveMemberTitle,
                                        aciklama: metinler.confirmRemoveMemberBody(
                                          u.gorunenAd,
                                        ),
                                        ikon: LucideIcons.userMinus,
                                        tehlikeliMi: true,
                                      );
                                      if (!onay) return;
                                      await depo.uyeyiOdadanCikar(
                                        odaId: widget.odaId,
                                        hedefKullaniciId: u.kullaniciId,
                                      );
                                      await _verileriYukle();
                                      if (mounted) {
                                        _bilgi(
                                          metinler.memberRemovedMsg(
                                            u.gorunenAd,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  itemBuilder: (_) => [
                                    PopupMenuItem(
                                      value: 'etiket',
                                      child: Text(
                                        context.metinler.editPersonTagAction,
                                        style: TextStyle(color: t.anaMetin),
                                      ),
                                    ),
                                    if (sahipMi && u.kullaniciId != uid)
                                      PopupMenuItem(
                                        value: 'yonetici',
                                        child: Text(
                                          u.rol == OdaRolu.yonetici
                                              ? context.metinler.removeAdminAction
                                              : context.metinler.makeAdminAction,
                                          style: TextStyle(color: t.anaMetin),
                                        ),
                                      ),
                                    if (u.kullaniciId != uid &&
                                        u.rol != OdaRolu.sahip &&
                                        (sahipMi || u.rol == OdaRolu.uye))
                                      PopupMenuItem(
                                        value: 'cikar',
                                        child: Text(
                                          context.metinler.removeFromRoomAction,
                                          style:
                                              TextStyle(color: t.hataKirmizi),
                                        ),
                                      ),
                                  ],
                                )
                              : null,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CamKart(
                  cocuk: Column(
                    children: [
                      if (yoneticiMi) ...[
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: t.anaVurgu,
                          title: Text(
                            context.metinler.publicRoomToggleTitle,
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            context.metinler.publicRoomToggleSubtitle,
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          value: _herkeseAcik,
                          onChanged: (v) async {
                            setState(() => _herkeseAcik = v);
                            await ref
                                .read(odaDeposuProvider)
                                .odaAyarlariniGuncelle(
                                  odaId: widget.odaId,
                                  herkeseAcikMi: v,
                                );
                          },
                        ),
                        if (_herkeseAcik) ...[
                          Divider(color: t.inceKenarlik),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              context.metinler.roomCategoryLabel,
                              style: TextStyle(color: t.anaMetin, fontSize: 14),
                            ),
                            trailing: DropdownButton<String>(
                              value: _kategori,
                              dropdownColor: t.yuzey,
                              style: TextStyle(
                                color: t.ikincilVurgu,
                                fontSize: 13,
                              ),
                              underline: const SizedBox.shrink(),
                              items: [
                                for (final entry
                                    in OdaKategorileri.etiketler.entries)
                                  DropdownMenuItem(
                                    value: entry.key,
                                    child: Text(
                                      context.odaKategorisiEtiketi(entry.key),
                                    ),
                                  ),
                              ],
                              onChanged: (v) async {
                                if (v == null) return;
                                setState(() => _kategori = v);
                                await ref
                                    .read(odaDeposuProvider)
                                    .odaAyarlariniGuncelle(
                                      odaId: widget.odaId,
                                      kategori: v,
                                    );
                              },
                            ),
                          ),
                        ],
                        Divider(color: t.inceKenarlik),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: t.anaVurgu,
                          title: Text(
                            context.metinler.joinApprovalToggleTitle,
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            context.metinler.joinApprovalToggleSubtitle,
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          value: _katilimOnayi,
                          onChanged: (v) async {
                            setState(() => _katilimOnayi = v);
                            await ref
                                .read(odaDeposuProvider)
                                .odaAyarlariniGuncelle(
                                  odaId: widget.odaId,
                                  katilimOnayiGerekliMi: v,
                                );
                          },
                        ),
                        Divider(color: t.inceKenarlik),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: t.anaVurgu,
                          title: Text(
                            context.metinler.threadsToggleTitle,
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            context.metinler.threadsToggleSubtitle,
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          value: _altTartismaAcik,
                          onChanged: (v) async {
                            setState(() => _altTartismaAcik = v);
                            await ref
                                .read(odaDeposuProvider)
                                .odaAyarlariniGuncelle(
                                  odaId: widget.odaId,
                                  altTartismaAcikMi: v,
                                );
                          },
                        ),
                        Divider(color: t.inceKenarlik),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: t.anaVurgu,
                          title: Text(
                            context.metinler.announcementModeTitle,
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            context.metinler.announcementModeSubtitle,
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          value: _duyuruModu,
                          onChanged: (v) async {
                            setState(() => _duyuruModu = v);
                            await ref
                                .read(odaDeposuProvider)
                                .odaAyarlariniGuncelle(
                                  odaId: widget.odaId,
                                  duyuruModuMu: v,
                                );
                          },
                        ),
                        Divider(color: t.inceKenarlik),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            context.metinler.disappearingMessagesTitle,
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            context.metinler.disappearingMessagesSubtitle,
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          trailing: DropdownButton<int>(
                            value: _sureliMesajSaniye,
                            dropdownColor: t.yuzey,
                            style: TextStyle(
                              color: t.ikincilVurgu,
                              fontSize: 13,
                            ),
                            underline: const SizedBox.shrink(),
                            items: [
                              DropdownMenuItem(value: 0, child: Text(context.metinler.offOption)),
                              DropdownMenuItem(
                                value: 86400,
                                child: Text(context.metinler.disappearing24Hours),
                              ),
                              DropdownMenuItem(
                                value: 604800,
                                child: Text(context.metinler.disappearing7Days),
                              ),
                              DropdownMenuItem(
                                value: 2592000,
                                child: Text(context.metinler.disappearing30Days),
                              ),
                            ],
                            onChanged: (v) async {
                              if (v == null) return;
                              setState(() => _sureliMesajSaniye = v);
                              await ref
                                  .read(odaDeposuProvider)
                                  .odaAyarlariniGuncelle(
                                    odaId: widget.odaId,
                                    sureliMesajSaniye: v,
                                  );
                            },
                          ),
                        ),
                        Divider(color: t.inceKenarlik),
                      ],
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeTrackColor: t.anaVurgu,
                        title: Text(
                          context.metinler.mediaVisibilityTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          context.metinler.mediaVisibilityRoomSubtitle,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                        value: _odaMedyaGorunurlugu,
                        onChanged: (v) async {
                          setState(() => _odaMedyaGorunurlugu = v);
                          await ref
                              .read(odaDeposuProvider)
                              .uyelikTercihleriniGuncelle(
                                odaId: widget.odaId,
                                medyaGorunurluguEzmesi: v,
                              );
                        },
                      ),
                      Divider(color: t.inceKenarlik),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          context.metinler.roomNotificationsTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          context.metinler.roomNotificationsSubtitle,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                        trailing: DropdownButton<String>(
                          value: _sessizSecimi,
                          dropdownColor: t.yuzey,
                          style: TextStyle(color: t.ikincilVurgu, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: [
                            DropdownMenuItem(value: 'acik', child: Text(context.metinler.muteOpen)),
                            DropdownMenuItem(value: '8s', child: Text(context.metinler.mute8Hours)),
                            DropdownMenuItem(value: '1h', child: Text(context.metinler.mute1Week)),
                            DropdownMenuItem(value: 'hep', child: Text(context.metinler.muteAlways)),
                          ],
                          onChanged: (v) async {
                            if (v == null) return;
                            setState(() => _sessizSecimi = v);
                            final bitis = switch (v) {
                              '8s' => DateTime.now().add(const Duration(hours: 8)),
                              '1h' => DateTime.now().add(const Duration(days: 7)),
                              'hep' => DateTime.utc(2099),
                              _ => DateTime.utc(1970),
                            };
                            await ref
                                .read(odaDeposuProvider)
                                .uyelikTercihleriniGuncelle(
                                  odaId: widget.odaId,
                                  sessizBitis: bitis,
                                );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                if (grupMu) ...[
                  const SizedBox(height: 12),
                  CamKart(
                    icBosluk: EdgeInsets.zero,
                    cocuk: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            (oda?.arsivliMi ?? false)
                                ? LucideIcons.archiveRestore
                                : LucideIcons.archive,
                            color: t.ikincilVurgu,
                          ),
                          title: Text(
                            (oda?.arsivliMi ?? false)
                                ? context.metinler.unarchiveChatAction
                                : context.metinler.archiveChatAction,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          onTap: () => _sohbetArsivDurumunuDegistir(
                            arsivle: !(oda?.arsivliMi ?? false),
                          ),
                        ),
                        Divider(height: 1, color: t.inceKenarlik),
                        ListTile(
                          leading:
                              Icon(LucideIcons.logOut, color: t.hataKirmizi),
                          title: Text(
                            sahipMi
                                ? context.metinler.transferOwnershipAndLeave
                                : context.metinler.leaveGroupTitle,
                            style: TextStyle(
                              color: t.hataKirmizi,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          onTap: () => _gruptanAyrilModaliniAc(
                            sahipMi: sahipMi,
                            uid: uid,
                          ),
                        ),
                        if (sahipMi) ...[
                          Divider(height: 1, color: t.inceKenarlik),
                          ListTile(
                            leading:
                                Icon(LucideIcons.trash2, color: t.hataKirmizi),
                            title: Text(
                              context.metinler.deleteGroupForEveryone,
                              style: TextStyle(
                                color: t.hataKirmizi,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            onTap: () async {
                              final onay = await onayPenceresiAc(
                                context,
                                baslik: context.metinler.deleteGroupConfirmTitle,
                                aciklama: context.metinler.deleteGroupConfirmBody,
                                onaylaMetni: context.metinler.delete,
                                ikon: LucideIcons.trash2,
                                tehlikeliMi: true,
                              );
                              if (!onay || !context.mounted) return;
                              await ref
                                  .read(odaDeposuProvider)
                                  .grubuSil(widget.odaId);
                              if (context.mounted) {
                                context.go(UygulamaRotalari.anaSayfa);
                              }
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ] else if (oda?.tur == OdaTuru.birebir) ...[
                  const SizedBox(height: 12),
                  CamKart(
                    icBosluk: EdgeInsets.zero,
                    cocuk: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            (oda?.arsivliMi ?? false)
                                ? LucideIcons.archiveRestore
                                : LucideIcons.archive,
                            color: t.ikincilVurgu,
                          ),
                          title: Text(
                            (oda?.arsivliMi ?? false)
                                ? context.metinler.unarchiveChatAction
                                : context.metinler.archiveChatAction,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          onTap: () => _sohbetArsivDurumunuDegistir(
                            arsivle: !(oda?.arsivliMi ?? false),
                          ),
                        ),
                        Divider(height: 1, color: t.inceKenarlik),
                        ListTile(
                          leading: Icon(
                            _karsiEngelliMi
                                ? LucideIcons.shieldCheck
                                : LucideIcons.ban,
                            color: _karsiEngelliMi
                                ? t.anaVurgu
                                : t.hataKirmizi,
                          ),
                          title: Text(
                            _karsiEngelliMi
                                ? context.metinler.unblockUserAction
                                : context.metinler.blockUserAction,
                            style: TextStyle(
                              color: _karsiEngelliMi
                                  ? t.anaVurgu
                                  : t.hataKirmizi,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          onTap: () => _kullaniciEngelDurumunuDegistir(
                            _uyeler.where((u) => u.kullaniciId != uid).firstOrNull,
                            engelle: !_karsiEngelliMi,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  /// WhatsApp tarzı Birebir DM Kişi Bilgisi görünümü (Üyeler kartı olmadan).
  Widget _dmKisiBilgisiGovdesi(
    UygulamaRenkTokenlari t,
    OdaModeli? oda,
    OdaUyesiModeli? karsi,
  ) {
    final ad = karsi?.gorunenAd ?? oda?.ad ?? context.metinler.personFallback;
    final kullaniciAdi = karsi?.kullaniciAdi ?? '';
    final biyo = karsi?.biyografi ?? '';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CamKart(
          cocuk: Column(
            children: [
              AvatarBileseni(
                ad: ad,
                fotoUrl: karsi?.avatarUrl ?? oda?.avatarUrl,
                yaricap: 46,
                cevrimiciMi: karsi != null &&
                    (ref.watch(cevrimiciKullanicilarProvider).value ??
                            const <String>{})
                        .contains(karsi.kullaniciId),
              ),
              const SizedBox(height: 12),
              Text(
                ad,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (kullaniciAdi.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  '@$kullaniciAdi',
                  style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                ),
              ],
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _dmHizliAksiyon(
                    t,
                    LucideIcons.messageSquare,
                    context.metinler.messageActionLabel,
                    () => context.pop(),
                  ),
                  const SizedBox(width: 12),
                  _dmHizliAksiyon(
                    t,
                    LucideIcons.folderArchive,
                    context.metinler.filesTabLabel,
                    () => context.push('/rooms/${widget.odaId}/vault'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  EtiketRozeti(
                    metin: context.metinler.streakDaysBadge(
                      oda?.seriSayaci ?? 0,
                    ),
                    renk: t.rozetVurgu,
                    ikon: LucideIcons.flame,
                  ),
                  EtiketRozeti(
                    metin: context.metinler.levelXpBadge(
                      oda?.seviye ?? 1,
                      oda?.xpPuani ?? 0,
                    ),
                    renk: t.ikincilVurgu,
                    ikon: LucideIcons.award,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (biyo.isNotEmpty) ...[
          const SizedBox(height: 12),
          CamKart(
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.metinler.aboutLabel,
                  style: TextStyle(
                    color: t.ikincilMetin,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  biyo,
                  style: TextStyle(color: t.anaMetin, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        CamKart(
          cocuk: SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            activeTrackColor: t.anaVurgu,
            title: Text(
              context.metinler.mediaVisibilityTitle,
              style: TextStyle(color: t.anaMetin, fontSize: 14),
            ),
            subtitle: Text(
              context.metinler.mediaVisibilityDmSubtitle,
              style: TextStyle(color: t.ikincilMetin, fontSize: 12),
            ),
            value: _odaMedyaGorunurlugu,
            onChanged: (v) async {
              setState(() => _odaMedyaGorunurlugu = v);
              await ref.read(odaDeposuProvider).uyelikTercihleriniGuncelle(
                    odaId: widget.odaId,
                    medyaGorunurluguEzmesi: v,
                  );
            },
          ),
        ),
        const SizedBox(height: 12),
        CamKart(
          icBosluk: EdgeInsets.zero,
          cocuk: Column(
            children: [
              ListTile(
                leading: Icon(
                  (_oda?.arsivliMi ?? false)
                      ? LucideIcons.archiveRestore
                      : LucideIcons.archive,
                  color: t.ikincilVurgu,
                ),
                title: Text(
                  (_oda?.arsivliMi ?? false)
                      ? context.metinler.unarchiveChatAction
                      : context.metinler.archiveChatAction,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onTap: () => _sohbetArsivDurumunuDegistir(
                  arsivle: !(_oda?.arsivliMi ?? false),
                ),
              ),
              Divider(height: 1, color: t.inceKenarlik),
              ListTile(
                leading: Icon(
                  _karsiEngelliMi ? LucideIcons.shieldCheck : LucideIcons.ban,
                  color: _karsiEngelliMi ? t.anaVurgu : t.hataKirmizi,
                ),
                title: Text(
                  _karsiEngelliMi
                      ? context.metinler.unblockPersonAction(ad)
                      : context.metinler.blockPersonAction(ad),
                  style: TextStyle(
                    color: _karsiEngelliMi ? t.anaVurgu : t.hataKirmizi,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onTap: () => _kullaniciEngelDurumunuDegistir(
                  karsi,
                  engelle: !_karsiEngelliMi,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dmHizliAksiyon(
    UygulamaRenkTokenlari t,
    IconData ikon,
    String etiket,
    VoidCallback tikla,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: tikla,
      child: Container(
        width: 96,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: t.yukseltilmisYuzey,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: t.inceKenarlik),
        ),
        child: Column(
          children: [
            Icon(ikon, size: 19, color: t.anaVurgu),
            const SizedBox(height: 5),
            Text(
              etiket,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _sohbetArsivDurumunuDegistir({required bool arsivle}) async {
    final metinler = context.metinler;
    final onay = await onayPenceresiAc(
      context,
      baslik: arsivle
          ? metinler.confirmArchiveTitle
          : metinler.confirmUnarchiveTitle,
      aciklama: arsivle
          ? metinler.confirmArchiveBody
          : metinler.confirmUnarchiveBody,
      ikon: arsivle ? LucideIcons.archive : LucideIcons.archiveRestore,
    );
    if (!onay || !mounted) return;
    await ref.read(odaDeposuProvider).uyelikTercihleriniGuncelle(
          odaId: widget.odaId,
          arsivliMi: arsivle,
        );
    if (!mounted) return;
    if (arsivle) {
      context.go(UygulamaRotalari.anaSayfa);
    } else {
      await _verileriYukle();
      if (mounted) _bilgi(metinler.chatUnarchivedMsg);
    }
  }

  Future<void> _kullaniciEngelDurumunuDegistir(
    OdaUyesiModeli? karsi, {
    required bool engelle,
  }) async {
    if (karsi == null) return;
    final metinler = context.metinler;
    final onay = await onayPenceresiAc(
      context,
      baslik:
          engelle ? metinler.blockUserAction : metinler.unblockUserAction,
      aciklama: engelle
          ? metinler.confirmBlockUserBody(karsi.gorunenAd)
          : metinler.confirmUnblockUserBody(karsi.gorunenAd),
      ikon: engelle ? LucideIcons.ban : LucideIcons.shieldCheck,
      tehlikeliMi: engelle,
    );
    if (!onay || !mounted) return;
    final sonuc = await ref.read(kimlikDeposuProvider).engellemeDurumunuAyarla(
          hedefKullaniciId: karsi.kullaniciId,
          engelle: engelle,
        );
    if (!mounted) return;
    if (sonuc is Basarili<void>) {
      setState(() => _karsiEngelliMi = engelle);
      _bilgi(
        engelle
            ? metinler.personBlockedMsg(karsi.gorunenAd)
            : metinler.personUnblockedMsg(karsi.gorunenAd),
      );
    }
  }

  String _rolMetni(OdaRolu rol) => switch (rol) {
        OdaRolu.sahip => context.metinler.roleOwner,
        OdaRolu.yonetici => context.metinler.roleAdmin,
        OdaRolu.uye => context.metinler.roleMember,
      };

  Color _hextenRenk(String? hex, Color yedek) {
    if (hex == null || hex.isEmpty) return yedek;
    final temiz = hex.replaceFirst('#', '');
    final deger = int.tryParse('FF$temiz', radix: 16);
    return deger != null ? Color(deger) : yedek;
  }
}
