import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 3 — Şifre Sıfırlama Ekranı (`/auth/forgot`).
class SifreSifirlamaEkrani extends ConsumerStatefulWidget {
  /// [SifreSifirlamaEkrani] oluşturur.
  const SifreSifirlamaEkrani({super.key});

  @override
  ConsumerState<SifreSifirlamaEkrani> createState() =>
      _SifreSifirlamaEkraniState();
}

class _SifreSifirlamaEkraniState extends ConsumerState<SifreSifirlamaEkrani> {
  final _eposta = TextEditingController();
  bool _yukleniyor = false;
  String? _durumMesaji;

  @override
  void dispose() {
    _eposta.dispose();
    super.dispose();
  }

  Future<void> _gonder() async {
    setState(() {
      _yukleniyor = true;
      _durumMesaji = null;
    });

    final sonuc = await ref
        .read(kimlikDeposuProvider)
        .sifreSifirlamaGonder(_eposta.text);
    if (!mounted) return;

    setState(() {
      _yukleniyor = false;
      _durumMesaji = switch (sonuc) {
        Basarili<void>() =>
          'Sıfırlama bağlantısı e-posta adresinize gönderildi.',
        Basarisiz<void>(:final hata) => hata.kullaniciMesaji,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          context.metinler.authResetPasswordTitle,
          style: const TextStyle(fontSize: 16),
        ),
      ),
      govde: Padding(
        padding: const EdgeInsets.all(20),
        child: CamKart(
          cocuk: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: t.anaVurgu.withValues(alpha: 0.14),
                child: Icon(LucideIcons.keyRound, color: t.anaVurgu, size: 24),
              ),
              const SizedBox(height: 16),
              Text(
                context.metinler.authForgotPassword,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Kayıtlı e-posta adresini yaz, yenileme bağlantısını hemen gönderelim.',
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
              ),
              const SizedBox(height: 16),
              TemaMetinAlani(
                denetleyici: _eposta,
                ipucu: context.metinler.authEmail,
                solIkon: LucideIcons.mail,
                klavyeTipi: TextInputType.emailAddress,
              ),
              if (_durumMesaji != null) ...[
                const SizedBox(height: 12),
                Text(
                  _durumMesaji!,
                  style: TextStyle(color: t.ikincilVurgu, fontSize: 13),
                ),
              ],
              const SizedBox(height: 16),
              AnaButon(
                etiket: context.metinler.sendResetLink,
                ikon: LucideIcons.send,
                yukleniyorMu: _yukleniyor,
                tiklandiginda: _gonder,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
