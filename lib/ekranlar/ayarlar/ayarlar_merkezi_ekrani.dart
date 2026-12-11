import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 13 — 5 Kategorili Ayarlar Merkezi (`/settings`).
class AyarlarMerkeziEkrani extends ConsumerWidget {
  /// [AyarlarMerkeziEkrani] oluşturur.
  const AyarlarMerkeziEkrani({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokenlar;
    final aktifTema = ref.watch(temaDenetleyiciProvider);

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
                const AvatarBileseni(ad: 'Hesabım', yaricap: 26, cevrimiciMi: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kayıtlı Profilim',
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Aktif Tema: ${aktifTema.ad}',
                        style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.pencil, size: 18, color: t.ikincilVurgu),
                  onPressed: () => context.push('/settings/privacy'),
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
                  () => context.push('/settings/privacy'),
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
                  LucideIcons.hardDrive,
                  'Depolama, Medya ve Güvenlik',
                  'Medya Görünürlüğü, önbellek temizliği, biyometrik kilit',
                  () => context.push('/settings/storage'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CamKart(
            icBosluk: EdgeInsets.zero,
            cocuk: ListTile(
              leading: const Icon(LucideIcons.logOut, color: Color(0xFFF87171)),
              title: const Text(
                'Güvenli Çıkış Yap',
                style: TextStyle(
                  color: Color(0xFFF87171),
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
                if (context.mounted) context.go(UygulamaRotalari.giris);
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
    String altBaslik,
    VoidCallback tikla,
  ) {
    return ListTile(
      leading: Icon(ikon, size: 20, color: t.anaVurgu),
      title: Text(
        baslik,
        style: TextStyle(
          color: t.anaMetin,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        altBaslik,
        style: TextStyle(color: t.ikincilMetin, fontSize: 12),
      ),
      trailing: Icon(LucideIcons.chevronRight, size: 18, color: t.ikincilMetin),
      onTap: tikla,
    );
  }
}
