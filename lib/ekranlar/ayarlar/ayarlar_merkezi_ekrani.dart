import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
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
    final aktifTema = ref.watch(temaDenetleyiciProvider);
    final ad = _profil?.gorunenAd ?? 'Profil yükleniyor...';
    final altBilgi = _profil != null
        ? '@${_profil!.kullaniciAdi} • ${aktifTema.ad}'
        : 'Aktif Tema: ${aktifTema.ad}';

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Ayarlar', style: TextStyle(fontSize: 17)),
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
                  'Hesap ve Gizlilik',
                  'Telefon görünürlüğü, son görülme, mavi tik, engellenenler',
                  () async {
                    await context.push('/settings/privacy');
                    if (mounted) await _profilYukle();
                  },
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.palette,
                  'Görünüm ve Forma Modları',
                  'Aydınlık, Karanlık, AMOLED ve 6 Takım Forma Modu',
                  () => context.push(UygulamaRotalari.temaStudyosu),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.sparkles,
                  'AI Tema Stüdyosu',
                  'İstediğin takımı veya stili yapay zeka ile anında üret',
                  () => context.push('/settings/ai-theme'),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.bellRing,
                  'Bildirimler',
                  'Mesaj, bahsetme, tepki, davet ve kilit ekranı gizliliği',
                  () => context.push('/settings/notifications'),
                ),
                Divider(height: 1, color: t.inceKenarlik),
                _ayarSatiri(
                  t,
                  LucideIcons.hardDrive,
                  'Depolama ve Güvenlik',
                  'Önbellek temizliği, kilit ekranı gizliliği, biyometrik kilit',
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
                'Güvenli Çıkış Yap',
                style: TextStyle(
                  color: t.hataKirmizi,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'Yerel önbellek ve bildirim tokenı temizlenir',
                style: TextStyle(color: t.ikincilMetin, fontSize: 12),
              ),
              onTap: () async {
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
