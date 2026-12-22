import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/direct_logo.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hareket_sistemi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 1 — Direct Açılış / Splash Ekranı (`/splash`).
///
/// `direct_brand_identity.md` Bölüm 8.2'deki 450ms açılış animasyonunu uygular:
/// 1) Yeşil konuşma balonu `scale(0.88 -> 1)` & `opacity(0 -> 1)` ile belirir.
/// 2) Beyaz chevron ok 180ms gecikmeyle `12px` kayarak yerine oturur.
/// 3) Kırmızı elmas son 120ms'de hafifçe parlayıp sabitlenir.
class AcilisEkrani extends StatefulWidget {
  /// [AcilisEkrani] oluşturur.
  const AcilisEkrani({super.key});

  @override
  State<AcilisEkrani> createState() => _AcilisEkraniState();
}

class _AcilisEkraniState extends State<AcilisEkrani>
    with SingleTickerProviderStateMixin {
  late final AnimationController _denetleyici;
  bool _baslatildi = false;

  @override
  void initState() {
    super.initState();
    _denetleyici = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_baslatildi) return;
    _baslatildi = true;
    if (DirectHareket.hareketAzaltildiMi(context)) {
      _denetleyici.duration = DirectHareket.reduced;
    }
    _denetleyici.forward();
  }

  @override
  void dispose() {
    _denetleyici.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final azalt = DirectHareket.hareketAzaltildiMi(context);

    return Scaffold(
      backgroundColor: t.zemin,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                AnimatedBuilder(
                  animation: _denetleyici,
                  builder: (context, _) {
                    final v = _denetleyici.value;
                    if (azalt) {
                      return DirectLogo(balonOpaklik: v);
                    }
                    final balonT = Curves.easeOutCubic.transform(
                      (v / 0.72).clamp(0.0, 1.0),
                    );
                    final okT = DirectHareket.fastCurve.transform(
                      ((v - 0.40) / 0.45).clamp(0.0, 1.0),
                    );
                    final elmasT = ((v - 0.73) / 0.27).clamp(0.0, 1.0);
                    final elmasPulse = elmasT < 0.5
                        ? elmasT * 2.0
                        : (1.0 - elmasT) * 2.0;

                    return DirectLogo(
                      balonOlcek: 0.88 + (0.12 * balonT),
                      balonOpaklik: balonT,
                      okKaymaPx: -12.0 * (1.0 - okT),
                      okOpaklik: okT,
                      elmasParlama: elmasPulse,
                    );
                  },
                ),
                const SizedBox(height: 18),
                Text(
                  context.metinler.appTitle,
                  style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    color: t.anaMetin,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.metinler.appTagline,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                ),
                const Spacer(),
                SizedBox(
                  width: 140,
                  child: LinearProgressIndicator(
                    minHeight: 3,
                    borderRadius: BorderRadius.circular(4),
                    color: t.anaVurgu,
                    backgroundColor: t.inceKenarlik,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  context.metinler.verifyingSession,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
