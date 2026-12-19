import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/sunum/uygulama_kilidi_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 16 — Depolama, Bildirim & Biyometrik Kilit Ayarları.
///
/// Not: Medya Görünürlüğü (Galeriye Kaydet) yalnızca oda bazlı ayar olarak
/// `OdaBilgisiEkrani` içinde yer alır.
class DepolamaMedyaAyarlariEkrani extends ConsumerStatefulWidget {
  /// [DepolamaMedyaAyarlariEkrani] oluşturur.
  const DepolamaMedyaAyarlariEkrani({super.key});

  @override
  ConsumerState<DepolamaMedyaAyarlariEkrani> createState() =>
      _DepolamaMedyaAyarlariEkraniState();
}

class _DepolamaMedyaAyarlariEkraniState
    extends ConsumerState<DepolamaMedyaAyarlariEkrani> {
  bool _kilitEkraniGizle = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = context.metinler;
    final kilit = ref.watch(uygulamaKilidiProvider);

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          m.storageAndSecurity,
          style: const TextStyle(fontSize: 16),
        ),
      ),
      govde: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CamKart(
            cocuk: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: t.anaVurgu,
                  title: Text(
                    m.hideLockscreenTitle,
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  subtitle: Text(
                    m.hideLockscreenSubtitle,
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                  value: _kilitEkraniGizle,
                  onChanged: (v) async {
                    setState(() => _kilitEkraniGizle = v);
                    await ref
                        .read(ayarlarVeAiTemaDeposuProvider)
                        .kategoriGuncelle(
                      sutunAdi: 'notification_settings',
                      yeniDeger: {'hide_lockscreen_preview': v},
                    );
                  },
                ),
                Divider(color: t.inceKenarlik),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: t.anaVurgu,
                  title: Text(
                    m.biometricLockTitle,
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                  subtitle: Text(
                    m.biometricLockSubtitle,
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                  value: kilit.aktifMi,
                  onChanged: (v) async {
                    final basarili = await ref
                        .read(uygulamaKilidiProvider.notifier)
                        .kilitTercihiniGuncelle(aktifMi: v);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          !basarili
                              ? m.biometricFailed
                              : (v
                                  ? m.biometricEnabled
                                  : m.biometricDisabled),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CamKart(
            cocuk: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(LucideIcons.trash2, color: t.anaVurgu),
              title: Text(
                m.cacheLimitTitle,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
              ),
              subtitle: Text(
                m.cacheLimitSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
