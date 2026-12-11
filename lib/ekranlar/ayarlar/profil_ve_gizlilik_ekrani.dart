import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 14 — Profil & Gizlilik Ayarları (`/settings/privacy`).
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
  String _telefonGorunurlugu = 'shared_rooms';
  bool _maviTikAcik = true;

  @override
  void dispose() {
    _gorunenAd.dispose();
    _biyografi.dispose();
    _telefon.dispose();
    super.dispose();
  }

  Future<void> _kaydet() async {
    await ref.read(kimlikDeposuProvider).profilGuncelle(
          gorunenAd: _gorunenAd.text.isEmpty ? null : _gorunenAd.text,
          biyografi: _biyografi.text,
          telefonE164: _telefon.text,
        );
    await ref.read(ayarlarVeAiTemaDeposuProvider).kategoriGuncelle(
      sutunAdi: 'privacy_settings',
      yeniDeger: {
        'phone_visibility': _telefonGorunurlugu,
        'read_receipts_enabled': _maviTikAcik,
      },
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil ve gizlilik ayarları kaydedildi.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Hesap ve Gizlilik', style: TextStyle(fontSize: 16)),
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CamKart(
            cocuk: Column(
              children: [
                TemaMetinAlani(
                  denetleyici: _gorunenAd,
                  ipucu: 'Görünen Ad Soyad',
                  solIkon: LucideIcons.user,
                ),
                const SizedBox(height: 12),
                TemaMetinAlani(
                  denetleyici: _biyografi,
                  ipucu: 'Hakkında / Biyografi',
                  solIkon: LucideIcons.fileText,
                ),
                const SizedBox(height: 12),
                TemaMetinAlani(
                  denetleyici: _telefon,
                  ipucu: 'Telefon (+905XXXXXXXXX)',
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
                    'Telefon Numarası Görünürlüğü',
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  trailing: DropdownButton<String>(
                    value: _telefonGorunurlugu,
                    dropdownColor: t.yuzey,
                    style: TextStyle(color: t.ikincilVurgu, fontSize: 13),
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 'everyone', child: Text('Herkes')),
                      DropdownMenuItem(
                        value: 'shared_rooms',
                        child: Text('Ortak Odalar'),
                      ),
                      DropdownMenuItem(
                        value: 'nobody',
                        child: Text('Hiç Kimse'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _telefonGorunurlugu = v);
                    },
                  ),
                ),
                Divider(color: t.inceKenarlik),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: t.anaVurgu,
                  title: Text(
                    'Okundu Bilgisi (Mavi Tik)',
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  value: _maviTikAcik,
                  onChanged: (v) => setState(() => _maviTikAcik = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AnaButon(
            etiket: 'Değişiklikleri Kaydet',
            ikon: LucideIcons.check,
            tiklandiginda: _kaydet,
          ),
        ],
      ),
    );
  }
}
