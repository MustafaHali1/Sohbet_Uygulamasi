import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 11 — Oda Bilgisi, Streak/XP İstatistikleri, Moderasyon & Üye Etiketleri.
class OdaBilgisiEkrani extends ConsumerStatefulWidget {
  /// [OdaBilgisiEkrani] oluşturur.
  const OdaBilgisiEkrani({required this.odaId, super.key});

  final String odaId;

  @override
  ConsumerState<OdaBilgisiEkrani> createState() => _OdaBilgisiEkraniState();
}

class _OdaBilgisiEkraniState extends ConsumerState<OdaBilgisiEkrani> {
  bool _duyuruModu = false;
  bool _odaMedyaGorunurlugu = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Oda Bilgisi', style: TextStyle(fontSize: 16)),
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CamKart(
            cocuk: Column(
              children: [
                const AvatarBileseni(ad: 'Sohbet Odası', yaricap: 34),
                const SizedBox(height: 12),
                Text(
                  'Sohbet Odası',
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    EtiketRozeti(
                      metin: 'Oda Serisi',
                      renk: t.rozetVurgu,
                      ikon: LucideIcons.flame,
                    ),
                    EtiketRozeti(
                      metin: 'Seviye 1 • XP',
                      renk: t.ikincilVurgu,
                      ikon: LucideIcons.award,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          CamKart(
            cocuk: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: t.anaVurgu,
                  title: Text(
                    'Duyuru Modu',
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  subtitle: Text(
                    'Yalnızca sahip ve yöneticiler mesaj gönderebilir',
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                  value: _duyuruModu,
                  onChanged: (v) async {
                    setState(() => _duyuruModu = v);
                    await ref.read(odaDeposuProvider).odaAyarlariniGuncelle(
                          odaId: widget.odaId,
                          duyuruModuMu: v,
                        );
                  },
                ),
                Divider(color: t.inceKenarlik),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: t.anaVurgu,
                  title: Text(
                    'Oda Medya Görünürlüğü',
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  subtitle: Text(
                    'Açıkken bu odadaki medyalar telefon galerisine kaydedilir',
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
