import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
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
  String _telefonGorunurlugu = 'shared_rooms';
  bool _maviTikAcik = true;
  bool _yukleniyor = true;
  bool _kaydediliyor = false;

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
        _maviTikAcik = (gizlilik['read_receipts_enabled'] as bool?) ?? true;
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
          'read_receipts_enabled': _maviTikAcik,
        },
      );
      if (!mounted) return;
      final hata = switch ((pSonuc, tSonuc)) {
        (Basarisiz<KullaniciProfili>(:final hata), _) => hata.kullaniciMesaji,
        (_, Basarisiz<void>(:final hata)) => hata.kullaniciMesaji,
        _ => null,
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            hata ?? 'Profil ve gizlilik ayarları kaydedildi.',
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
        title: const Text('Hesap ve Gizlilik', style: TextStyle(fontSize: 16)),
      ),
      govde: _yukleniyor
          ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CamKart(
                  cocuk: Row(
                    children: [
                      AvatarBileseni(
                        ad: _gorunenAd.text.isEmpty ? 'Profil' : _gorunenAd.text,
                        yaricap: 26,
                        cevrimiciMi: true,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _kullaniciAdi.isEmpty
                                  ? 'Kullanıcı'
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
                          style:
                              TextStyle(color: t.ikincilVurgu, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(
                              value: 'everyone',
                              child: Text('Herkes'),
                            ),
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
                            if (v != null) {
                              setState(() => _telefonGorunurlugu = v);
                            }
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
                  yukleniyorMu: _kaydediliyor,
                  tiklandiginda: _kaydet,
                ),
              ],
            ),
    );
  }
}
