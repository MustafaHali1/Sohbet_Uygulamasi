import 'package:flutter/material.dart';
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
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/dil/dil_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 13 — 5 Kategorili Ayarlar Merkezi (`/settings`).
class AyarlarMerkeziEkrani extends ConsumerStatefulWidget {
  /// [AyarlarMerkeziEkrani] oluşturur.
  const AyarlarMerkeziEkrani({super.key});

  @override
  ConsumerState<AyarlarMerkeziEkrani> createState() =>
      _AyarlarMerkeziEkraniState();
}

class _AyarlarMerkeziEkraniState extends ConsumerState<AyarlarMerkeziEkrani> {
  KullaniciProfili? _profil;

  @override
  void initState() {
    super.initState();
    Future.microtask(_profilYukle);
  }

  Future<void> _profilYukle() async {
    final sonuc = await ref.read(kimlikDeposuProvider).aktifKullaniciyiGetir();
    if (!mounted) return;
    if (sonuc case Basarili<KullaniciProfili?>(:final veri)) {
      setState(() => _profil = veri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;
    final dilDurumu = ref.watch(dilDenetleyiciProvider);
    final aktifTema = ref.watch(temaDenetleyiciProvider);
    final ad = _profil?.gorunenAd ?? m.loading;
    final altBilgi = _profil != null
        ? '@${_profil!.kullaniciAdi} • ${aktifTema.ad}'
        : aktifTema.ad;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(m.tabSettings, style: const TextStyle(fontSize: 17)),
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CamKart(
            cocuk: Row(
              children: [
                AvatarBileseni(
                  ad: ad,
                  fotoUrl: _profil?.avatarUrl,
                  yaricap: 26,
                  cevrimiciMi: _profil != null &&
                      (ref.watch(cevrimiciKullanicilarProvider).value ??
                              const <String>{})
                          .contains(_profil!.id),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ad,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        altBilgi,
                        style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                      ),
                      if ((_profil?.biyografi ?? '').isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          _profil!.biyografi,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.pencil, size: 18, color: t.ikincilVurgu),
                  onPressed: () async {
                    await context.push('/settings/privacy');
                    if (mounted) await _profilYukle();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CamKart(
            icBosluk: const EdgeInsets.symmetric(vertical: 6),
            cocuk: Column(
              children: [
                _ayarSatiri(
                  t,
                  LucideIcons.shield,
                  m.accountAndPrivacy,
                  m.accountAndPrivacySubtitle,
                  () async {
                    await context.push('/settings/privacy');
                    if (mounted) await _profilYukle();
                  },
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.languages,
                  m.appLanguage,
                  dilDurumu.secilenKod == 'system'
                      ? m.phoneLanguage
                      : dilDurumu.secilenAd,
                  () => _dilSecimMenusunuAc(t),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.palette,
                  m.appearanceAndThemes,
                  m.appearanceAndThemesSubtitle,
                  () => context.push(UygulamaRotalari.temaStudyosu),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.bellRing,
                  m.notifications,
                  m.notificationsSubtitle,
                  () => context.push('/settings/notifications'),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.hardDrive,
                  m.storageAndSecurity,
                  m.storageAndSecuritySubtitle,
                  () => context.push('/settings/storage'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CamKart(
            icBosluk: EdgeInsets.zero,
            cocuk: ListTile(
              leading: Icon(LucideIcons.logOut, color: t.hataKirmizi),
              title: Text(
                m.safeLogout,
                style: TextStyle(
                  color: t.hataKirmizi,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                m.safeLogoutSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 12),
              ),
              onTap: () async {
                final onay = await onayPenceresiAc(
                  context,
                  baslik: m.confirmLogoutTitle,
                  aciklama: m.confirmLogoutBody,
                  onaylaMetni: m.safeLogout,
                  ikon: LucideIcons.logOut,
                  tehlikeliMi: true,
                );
                if (!onay || !context.mounted) return;
                await ref.read(kimlikDeposuProvider).guvenliCikisYap();
                if (context.mounted) {
                  context.go(UygulamaRotalari.giris);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _dilSecimMenusunuAc(UygulamaRenkTokenlari t) async {
    final m = context.metinler;
    final secili = ref.read(dilDenetleyiciProvider).secilenKod;

    final yeniKod = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: t.yuzey,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                m.appLanguage,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: desteklenenDilSecenekleri.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: t.inceKenarlik),
                  itemBuilder: (_, i) {
                    final secenek = desteklenenDilSecenekleri[i];
                    final aktif = secenek.kod == secili;
                    final baslik = secenek.kod == 'system'
                        ? m.phoneLanguage
                        : secenek.yerelAd;
                    final alt = secenek.kod == 'system'
                        ? m.phoneLanguageDesc
                        : secenek.altBilgi;
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                      leading: Icon(
                        secenek.kod == 'system'
                            ? LucideIcons.smartphone
                            : LucideIcons.globe,
                        size: 19,
                        color: aktif ? t.anaVurgu : t.ikincilMetin,
                      ),
                      title: Text(
                        baslik,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 14,
                          fontWeight:
                              aktif ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        alt,
                        style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                      ),
                      trailing: aktif
                          ? Icon(LucideIcons.check, size: 18, color: t.anaVurgu)
                          : null,
                      onTap: () => Navigator.of(ctx).pop(secenek.kod),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (yeniKod != null && yeniKod != secili) {
      await ref.read(dilDenetleyiciProvider.notifier).dilSec(yeniKod);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.metinler.languageChanged)),
      );
    }
  }

  Widget _ayarSatiri(
    UygulamaRenkTokenlari t,
    IconData ikon,
    String baslik,
    String alt,
    VoidCallback tikla,
  ) {
    return ListTile(
      leading: Icon(ikon, size: 20, color: t.anaVurgu),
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
      trailing: Icon(LucideIcons.chevronRight, size: 17, color: t.ikincilMetin),
      onTap: tikla,
    );
  }
}
