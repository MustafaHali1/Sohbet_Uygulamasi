import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/onay_penceresi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 14 — Canlı Profil & Gizlilik Ayarları (`/settings/privacy`).
///
/// Açılışta Supabase `profiles` ve `user_preferences` tablolarından kullanıcının
/// gerçek bilgilerini yükler ve değişiklikleri sunucuya kaydeder.
class ProfilVeGizlilikEkrani extends ConsumerStatefulWidget {
  /// [ProfilVeGizlilikEkrani] oluşturur.
  const ProfilVeGizlilikEkrani({super.key});

  @override
  ConsumerState<ProfilVeGizlilikEkrani> createState() =>
      _ProfilVeGizlilikEkraniState();
}

class _ProfilVeGizlilikEkraniState
    extends ConsumerState<ProfilVeGizlilikEkrani> {
  final _gorunenAd = TextEditingController();
  final _biyografi = TextEditingController();
  final _telefon = TextEditingController();

  String _kullaniciAdi = '';
  String _eposta = '';
  String? _avatarUrl;
  String _telefonGorunurlugu = 'shared_rooms';
  String _grupEklemePolitikasi = 'approval_required';
  bool _maviTikAcik = true;
  bool _cevrimiciGorunurlukAcik = true;
  bool _yukleniyor = true;
  bool _kaydediliyor = false;
  bool _avatarYukleniyor = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_profiliYukle);
  }

  Future<void> _profiliYukle() async {
    final eposta = ref.read(supabaseIstemciProvider).auth.currentUser?.email ?? '';
    final profilSonuc =
        await ref.read(kimlikDeposuProvider).aktifKullaniciyiGetir();
    final tercihSonuc =
        await ref.read(ayarlarVeAiTemaDeposuProvider).tercihleriGetir();

    if (!mounted) return;
    setState(() {
      _eposta = eposta;
      if (profilSonuc case Basarili<KullaniciProfili?>(:final veri)
          when veri != null) {
        _kullaniciAdi = veri.kullaniciAdi;
        _avatarUrl = veri.avatarUrl;
        _gorunenAd.text = veri.gorunenAd;
        _biyografi.text = veri.biyografi;
        _telefon.text = veri.telefonE164 ?? '';
      }
      if (tercihSonuc case Basarili<Map<String, dynamic>>(:final veri)) {
        final gizlilik =
            (veri['privacy_settings'] as Map<String, dynamic>?) ?? const {};
        final gorunurluk = gizlilik['phone_visibility'] as String?;
        if (gorunurluk == 'everyone' ||
            gorunurluk == 'shared_rooms' ||
            gorunurluk == 'nobody') {
          _telefonGorunurlugu = gorunurluk!;
        }
        final grupPolitikasi = gizlilik['group_add_policy'] as String?;
        if (grupPolitikasi == 'approval_required' ||
            grupPolitikasi == 'everyone' ||
            grupPolitikasi == 'nobody') {
          _grupEklemePolitikasi = grupPolitikasi!;
        }
        _maviTikAcik = (gizlilik['read_receipts_enabled'] as bool?) ?? true;
        _cevrimiciGorunurlukAcik =
            (gizlilik['online_status_visible'] as bool?) ?? true;
      }
      _yukleniyor = false;
    });
  }

  @override
  void dispose() {
    _gorunenAd.dispose();
    _biyografi.dispose();
    _telefon.dispose();
    super.dispose();
  }

  Future<void> _profilFotografiMenusunuAc() async {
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
                context.metinler.pickFromGallery,
                style: TextStyle(color: t.anaMetin),
              ),
              onTap: () => Navigator.of(ctx).pop('sec'),
            ),
            if (_avatarUrl != null && _avatarUrl!.isNotEmpty)
              ListTile(
                leading: Icon(LucideIcons.trash2, color: t.hataKirmizi),
                title: Text(
                  context.metinler.removeAvatar,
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
      setState(() => _avatarYukleniyor = true);
      final sonuc = await ref
          .read(avatarYuklemeServisiProvider)
          .kisiAvatariYukle(File(yol));
      if (!mounted) return;
      setState(() => _avatarYukleniyor = false);
      switch (sonuc) {
        case Basarili<String>(:final veri):
          setState(() => _avatarUrl = veri);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.metinler.avatarUpdated)),
          );
        case Basarisiz<String>(:final hata):
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(hata.kullaniciMesaji)),
          );
      }
    } else if (secim == 'kaldir') {
      final onay = await onayPenceresiAc(
        context,
        baslik: context.metinler.confirmRemovePhotoTitle,
        aciklama: context.metinler.confirmRemovePhotoBody,
        ikon: LucideIcons.trash2,
        tehlikeliMi: true,
      );
      if (!onay || !mounted) return;
      setState(() => _avatarYukleniyor = true);
      final sonuc =
          await ref.read(avatarYuklemeServisiProvider).kisiAvatariniKaldir();
      if (!mounted) return;
      setState(() => _avatarYukleniyor = false);
      if (sonuc case Basarili<void>()) {
        setState(() => _avatarUrl = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.metinler.avatarRemoved)),
        );
      }
    }
  }

  Future<void> _kaydet() async {
    FocusScope.of(context).unfocus();
    setState(() => _kaydediliyor = true);
    try {
      final pSonuc = await ref.read(kimlikDeposuProvider).profilGuncelle(
            gorunenAd: _gorunenAd.text.trim().isEmpty ? null : _gorunenAd.text,
            biyografi: _biyografi.text,
            telefonE164: _telefon.text,
          );
      final tSonuc =
          await ref.read(ayarlarVeAiTemaDeposuProvider).kategoriGuncelle(
        sutunAdi: 'privacy_settings',
        yeniDeger: {
          'phone_visibility': _telefonGorunurlugu,
          'group_add_policy': _grupEklemePolitikasi,
          'read_receipts_enabled': _maviTikAcik,
          'online_status_visible': _cevrimiciGorunurlukAcik,
        },
      );
      if (tSonuc is Basarili<void>) {
        await ref
            .read(uygulamaCevrimiciServisiProvider)
            .gorunurlukGuncelle(_cevrimiciGorunurlukAcik);
      }
      if (!mounted) return;
      final hata = switch ((pSonuc, tSonuc)) {
        (Basarisiz<KullaniciProfili>(:final hata), _) => hata.kullaniciMesaji,
        (_, Basarisiz<void>(:final hata)) => hata.kullaniciMesaji,
        _ => null,
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            hata ?? context.metinler.settingsSaved,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _kaydediliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          context.metinler.accountAndPrivacy,
          style: const TextStyle(fontSize: 16),
        ),
      ),
      govde: _yukleniyor
          ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CamKart(
                  cocuk: Row(
                    children: [
                      GestureDetector(
                        onTap: _avatarYukleniyor
                            ? null
                            : _profilFotografiMenusunuAc,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            AvatarBileseni(
                              ad: _gorunenAd.text.isEmpty
                                  ? 'Profil'
                                  : _gorunenAd.text,
                              fotoUrl: _avatarUrl,
                              yaricap: 28,
                              cevrimiciMi:
                                  !_avatarYukleniyor && _cevrimiciGorunurlukAcik,
                            ),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: t.anaVurgu,
                                shape: BoxShape.circle,
                              ),
                              child: _avatarYukleniyor
                                  ? SizedBox(
                                      width: 12,
                                      height: 12,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: t.vurguUstuMetin,
                                      ),
                                    )
                                  : Icon(
                                      LucideIcons.camera,
                                      size: 12,
                                      color: t.vurguUstuMetin,
                                    ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _kullaniciAdi.isEmpty
                                  ? context.metinler.userFallback
                                  : '@$_kullaniciAdi',
                              style: TextStyle(
                                color: t.anaMetin,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (_eposta.isNotEmpty)
                              Text(
                                _eposta,
                                style: TextStyle(
                                  color: t.ikincilMetin,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CamKart(
                  cocuk: Column(
                    children: [
                      TemaMetinAlani(
                        denetleyici: _gorunenAd,
                        ipucu: context.metinler.authDisplayName,
                        solIkon: LucideIcons.user,
                      ),
                      const SizedBox(height: 12),
                      TemaMetinAlani(
                        denetleyici: _biyografi,
                        ipucu: context.metinler.bioHint,
                        solIkon: LucideIcons.fileText,
                      ),
                      const SizedBox(height: 12),
                      TemaMetinAlani(
                        denetleyici: _telefon,
                        ipucu: context.metinler.phoneHint,
                        solIkon: LucideIcons.phone,
                        klavyeTipi: TextInputType.phone,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CamKart(
                  cocuk: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          context.metinler.phoneVisibilityTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        trailing: DropdownButton<String>(
                          value: _telefonGorunurlugu,
                          dropdownColor: t.yuzey,
                          style:
                              TextStyle(color: t.ikincilVurgu, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: [
                            DropdownMenuItem(
                              value: 'everyone',
                              child: Text(context.metinler.visibilityEveryone),
                            ),
                            DropdownMenuItem(
                              value: 'shared_rooms',
                              child:
                                  Text(context.metinler.visibilitySharedRooms),
                            ),
                            DropdownMenuItem(
                              value: 'nobody',
                              child: Text(context.metinler.visibilityNobody),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setState(() => _telefonGorunurlugu = v);
                            }
                          },
                        ),
                      ),
                      Divider(color: t.inceKenarlik),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          context.metinler.groupAddPolicyTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          context.metinler.groupAddPolicySubtitle,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                        ),
                        trailing: DropdownButton<String>(
                          value: _grupEklemePolitikasi,
                          dropdownColor: t.yuzey,
                          style:
                              TextStyle(color: t.ikincilVurgu, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: [
                            DropdownMenuItem(
                              value: 'approval_required',
                              child: Text(
                                  context.metinler.policyApprovalRequired),
                            ),
                            DropdownMenuItem(
                              value: 'everyone',
                              child: Text(context.metinler.policyEveryone),
                            ),
                            DropdownMenuItem(
                              value: 'nobody',
                              child: Text(context.metinler.visibilityNobody),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setState(() => _grupEklemePolitikasi = v);
                            }
                          },
                        ),
                      ),
                      Divider(color: t.inceKenarlik),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeTrackColor: t.anaVurgu,
                        title: Text(
                          context.metinler.readReceiptsTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        value: _maviTikAcik,
                        onChanged: (v) => setState(() => _maviTikAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeTrackColor: t.anaVurgu,
                        title: Text(
                          context.metinler.onlineDotTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          context.metinler.onlineDotSubtitle,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                        ),
                        value: _cevrimiciGorunurlukAcik,
                        onChanged: (v) =>
                            setState(() => _cevrimiciGorunurlukAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(LucideIcons.ban, color: t.hataKirmizi),
                        title: Text(
                          context.metinler.blockedUsersTitle,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          context.metinler.blockedUsersSubtitle,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                        ),
                        trailing: Icon(
                          LucideIcons.chevronRight,
                          size: 18,
                          color: t.ikincilMetin,
                        ),
                        onTap: _engellenenKullanicilariAc,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AnaButon(
                  etiket: context.metinler.saveChanges,
                  ikon: LucideIcons.check,
                  yukleniyorMu: _kaydediliyor,
                  tiklandiginda: _kaydet,
                ),
              ],
            ),
    );
  }

  Future<void> _engellenenKullanicilariAc() async {
    final t = context.tokenlar;
    final metinler = context.metinler;
    final sonuc =
        await ref.read(kimlikDeposuProvider).engellenenKullanicilariGetir();
    if (!mounted) return;
    if (sonuc case Basarisiz<List<KullaniciProfili>>(:final hata)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(hata.kullaniciMesaji)),
      );
      return;
    }
    final liste = List<KullaniciProfili>.from(
      (sonuc as Basarili<List<KullaniciProfili>>).veri,
    );

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.yuzey,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  metinler.blockedUsersTitle,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                if (liste.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Icon(
                          LucideIcons.shieldCheck,
                          size: 32,
                          color: t.ikincilMetin,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          metinler.noBlockedUsers,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                        ),
                      ],
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(ctx).size.height * 0.5,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: liste.length,
                      separatorBuilder: (_, _) =>
                          Divider(height: 1, color: t.inceKenarlik),
                      itemBuilder: (_, i) {
                        final kisi = liste[i];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: AvatarBileseni(
                            ad: kisi.gorunenAd,
                            yaricap: 20,
                          ),
                          title: Text(
                            kisi.gorunenAd,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            '@${kisi.kullaniciAdi}',
                            style: TextStyle(
                              color: t.ikincilMetin,
                              fontSize: 12,
                            ),
                          ),
                          trailing: TextButton(
                            onPressed: () async {
                              final onay = await onayPenceresiAc(
                                ctx,
                                baslik: metinler.unblockUserAction,
                                aciklama: metinler
                                    .confirmUnblockUserBody(kisi.gorunenAd),
                                ikon: LucideIcons.shieldCheck,
                              );
                              if (!onay) return;
                              final kaldirSonuc = await ref
                                  .read(kimlikDeposuProvider)
                                  .engellemeDurumunuAyarla(
                                    hedefKullaniciId: kisi.id,
                                    engelle: false,
                                  );
                              if (kaldirSonuc is Basarili<void>) {
                                setSheetState(() => liste.removeAt(i));
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        metinler
                                            .personUnblockedMsg(kisi.gorunenAd),
                                      ),
                                    ),
                                  );
                                }
                              }
                            },
                            child: Text(
                              metinler.unblockUserAction,
                              style: TextStyle(
                                color: t.anaVurgu,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
