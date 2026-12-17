import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Tek Merkezli Bildirim Ayarları Ekranı (`/settings/notifications`).
class BildirimAyarlariEkrani extends ConsumerStatefulWidget {
  /// [BildirimAyarlariEkrani] oluşturur.
  const BildirimAyarlariEkrani({super.key});

  @override
  ConsumerState<BildirimAyarlariEkrani> createState() =>
      _BildirimAyarlariEkraniState();
}

class _BildirimAyarlariEkraniState
    extends ConsumerState<BildirimAyarlariEkrani> {
  bool _yukleniyor = true;
  bool _kaydediliyor = false;

  bool _birebirAcik = true;
  bool _grupAcik = true;
  bool _bahsetmeAcik = true;
  bool _tepkiAcik = true;
  bool _davetAcik = true;
  bool _hatirlatmaAcik = true;
  bool _sessizdeBahsetmeEz = true;
  bool _kilitEkraniGizle = false;
  bool _sesAcik = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(_ayarlariYukle);
  }

  Future<void> _ayarlariYukle() async {
    final sonuc =
        await ref.read(ayarlarVeAiTemaDeposuProvider).tercihleriGetir();
    if (!mounted) return;
    if (sonuc case Basarili<Map<String, dynamic>>(:final veri)) {
      final b =
          (veri['notification_settings'] as Map<String, dynamic>?) ?? const {};
      setState(() {
        _birebirAcik = (b['direct_enabled'] as bool?) ?? true;
        _grupAcik = (b['group_enabled'] as bool?) ?? true;
        _bahsetmeAcik = (b['mentions_enabled'] as bool?) ?? true;
        _tepkiAcik = (b['reactions_enabled'] as bool?) ?? true;
        _davetAcik = (b['invitations_enabled'] as bool?) ?? true;
        _hatirlatmaAcik = (b['reminders_enabled'] as bool?) ?? true;
        _sessizdeBahsetmeEz = (b['mention_override_mute'] as bool?) ?? true;
        _kilitEkraniGizle = (b['hide_lockscreen_preview'] as bool?) ?? false;
        _sesAcik = (b['sound_enabled'] as bool?) ?? true;
        _yukleniyor = false;
      });
    } else {
      setState(() => _yukleniyor = false);
    }
  }

  Future<void> _kaydet() async {
    setState(() => _kaydediliyor = true);
    final sonuc =
        await ref.read(ayarlarVeAiTemaDeposuProvider).kategoriGuncelle(
      sutunAdi: 'notification_settings',
      yeniDeger: {
        'direct_enabled': _birebirAcik,
        'group_enabled': _grupAcik,
        'mentions_enabled': _bahsetmeAcik,
        'reactions_enabled': _tepkiAcik,
        'invitations_enabled': _davetAcik,
        'reminders_enabled': _hatirlatmaAcik,
        'mention_override_mute': _sessizdeBahsetmeEz,
        'hide_lockscreen_preview': _kilitEkraniGizle,
        'sound_enabled': _sesAcik,
      },
    );
    if (!mounted) return;
    setState(() => _kaydediliyor = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          sonuc is Basarili<void>
              ? 'Bildirim ayarları kaydedildi.'
              : 'Bildirim ayarları kaydedilemedi.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Bildirim Ayarları', style: TextStyle(fontSize: 16)),
      ),
      govde: _yukleniyor
          ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CamKart(
                  cocuk: Column(
                    children: [
                      _anahtar(
                        t,
                        'Birebir Mesajlar',
                        'Özel sohbetlerden gelen mesaj bildirimleri',
                        _birebirAcik,
                        (v) => setState(() => _birebirAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Grup Mesajları ve Alt Tartışmalar',
                        'Grup sohbetleri ve alt tartışma yanıtları',
                        _grupAcik,
                        (v) => setState(() => _grupAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        '@Bahsetmeler ve Dürtme',
                        'Biri senden bahsettiğinde veya dürttüğünde',
                        _bahsetmeAcik,
                        (v) => setState(() => _bahsetmeAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Emoji Tepkileri',
                        'Mesajına emoji tepkisi bırakıldığında',
                        _tepkiAcik,
                        (v) => setState(() => _tepkiAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Grup Davetleri ve Katılım İstekleri',
                        'Yeni grup daveti, katılım isteği ve onaylar',
                        _davetAcik,
                        (v) => setState(() => _davetAcik = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Hatırlatmalar (Bana Hatırlat)',
                        'İşaretlediğin mesajların zamanı geldiğinde',
                        _hatirlatmaAcik,
                        (v) => setState(() => _hatirlatmaAcik = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CamKart(
                  cocuk: Column(
                    children: [
                      _anahtar(
                        t,
                        'Sessiz Odada Bile @Bahsetmeleri Bildir',
                        'Oda sessize alınsa bile @bahsetmelerde bildirim al',
                        _sessizdeBahsetmeEz,
                        (v) => setState(() => _sessizdeBahsetmeEz = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Kilit Ekranında Mesaj İçeriğini Gizle',
                        'Bildirimlerde yalnızca "Sohbet • Yeni bildirim" yazar',
                        _kilitEkraniGizle,
                        (v) => setState(() => _kilitEkraniGizle = v),
                      ),
                      Divider(color: t.inceKenarlik),
                      _anahtar(
                        t,
                        'Bildirim Sesi ve Titreşim',
                        'Kapatıldığında bildirimler sessiz düşer',
                        _sesAcik,
                        (v) => setState(() => _sesAcik = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AnaButon(
                  etiket: 'Bildirim Ayarlarını Kaydet',
                  ikon: LucideIcons.check,
                  yukleniyorMu: _kaydediliyor,
                  tiklandiginda: _kaydet,
                ),
              ],
            ),
    );
  }

  Widget _anahtar(
    UygulamaRenkTokenlari t,
    String baslik,
    String alt,
    bool deger,
    ValueChanged<bool> degisti,
  ) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      activeTrackColor: t.anaVurgu,
      title: Text(baslik, style: TextStyle(color: t.anaMetin, fontSize: 14)),
      subtitle:
          Text(alt, style: TextStyle(color: t.ikincilMetin, fontSize: 11)),
      value: deger,
      onChanged: degisti,
    );
  }
}
