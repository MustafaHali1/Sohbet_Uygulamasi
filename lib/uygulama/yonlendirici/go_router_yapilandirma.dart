import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/ai_tema_studyosu_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/ayarlar_merkezi_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/bildirim_ayarlari_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/depolama_medya_ayarlari_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/profil_ve_gizlilik_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/ayarlar/tema_studyosu_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/kimlik/acilis_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/kimlik/giris_kayit_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/kimlik/sifre_sifirlama_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/kimlik/uygulama_kilidi_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/alt_tartisma_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/dosya_kasasi_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/medya_onizleme_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/oda_bilgisi_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/sohbet_odasi_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/sohbetler/istekler_ve_davetler_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/sohbetler/sohbetler_ana_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/sohbetler/yeni_sohbet_ve_oda_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/sohbetler/yildizli_ve_arsiv_ekrani.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/sunum/uygulama_kilidi_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// 17 Tam Ekranı GoRouter + Auth/Kilit korumasıyla bağlayan merkezi yönlendirici.
final uygulamaYonlendiriciProvider = Provider<GoRouter>((ref) {
  final yenilemeTetikleyici = ValueNotifier<int>(0);
  var acilisBekleniyor = OrtamDegiskenleri.bulutYapilandirildiMi;
  Timer? acilisZamanlayici;
  if (acilisBekleniyor) {
    acilisZamanlayici = Timer(const Duration(seconds: 5), () {
      acilisBekleniyor = false;
      yenilemeTetikleyici.value++;
    });
  }
  ref
    ..listen<KilitDurumu>(uygulamaKilidiProvider, (_, __) {
      yenilemeTetikleyici.value++;
    })
    ..onDispose(() {
      acilisZamanlayici?.cancel();
      yenilemeTetikleyici.dispose();
    });

  return GoRouter(
    initialLocation:
        acilisBekleniyor ? UygulamaRotalari.acilis : UygulamaRotalari.giris,
    refreshListenable: yenilemeTetikleyici,
    redirect: (context, state) {
      final kilit = ref.read(uygulamaKilidiProvider);
      final oturumAcik = OrtamDegiskenleri.bulutYapilandirildiMi &&
          Supabase.instance.client.auth.currentSession != null;

      return yonlendirmeKarariVer(
        hedefYol: state.uri.toString(),
        oturumYukleniyorMu: acilisBekleniyor,
        oturumAcikMi: oturumAcik,
        biyometrikKilitAktifMi: kilit.aktifMi,
        uygulamaKilitliMi: kilit.kilitliMi,
      );
    },
    routes: [
      GoRoute(
        path: UygulamaRotalari.acilis,
        builder: (_, __) => const AcilisEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.giris,
        builder: (_, __) => const GirisKayitEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.kayit,
        builder: (_, __) => const GirisKayitEkrani(kayitModuBaslangic: true),
      ),
      GoRoute(
        path: UygulamaRotalari.sifreSifirla,
        builder: (_, __) => const SifreSifirlamaEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.kilit,
        builder: (_, state) => UygulamaKilidiEkrani(
          hedefYol: state.uri.queryParameters['next'],
        ),
      ),
      GoRoute(
        path: UygulamaRotalari.anaSayfa,
        builder: (_, __) => const SohbetlerAnaEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.yeniOda,
        builder: (_, __) => const YeniSohbetVeOdaEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.istekler,
        builder: (_, __) => const IsteklerVeDavetlerEkrani(),
      ),
      GoRoute(
        path: '/starred',
        builder: (_, __) => const YildizliVeArsivEkrani(arsivModu: false),
      ),
      GoRoute(
        path: '/archived',
        builder: (_, __) => const YildizliVeArsivEkrani(arsivModu: true),
      ),
      GoRoute(
        path: '/rooms/:roomId',
        builder: (_, state) => SohbetOdasiEkrani(
          odaId: state.pathParameters['roomId']!,
        ),
      ),
      GoRoute(
        path: '/rooms/:roomId/thread/:rootMsgId',
        builder: (_, state) => AltTartismaEkrani(
          odaId: state.pathParameters['roomId']!,
          kokMesajId: state.pathParameters['rootMsgId']!,
        ),
      ),
      GoRoute(
        path: '/rooms/:roomId/vault',
        builder: (_, state) => DosyaKasasiEkrani(
          odaId: state.pathParameters['roomId']!,
        ),
      ),
      GoRoute(
        path: '/rooms/:roomId/info',
        builder: (_, state) => OdaBilgisiEkrani(
          odaId: state.pathParameters['roomId']!,
        ),
      ),
      GoRoute(
        path: '/media/viewer',
        builder: (_, state) => MedyaOnizlemeEkrani(
          baslik: state.uri.queryParameters['title'] ?? 'Medya',
          tekSeferlikMi: state.uri.queryParameters['once'] == 'true',
        ),
      ),
      GoRoute(
        path: UygulamaRotalari.ayarlar,
        builder: (_, __) => const AyarlarMerkeziEkrani(),
      ),
      GoRoute(
        path: '/settings/privacy',
        builder: (_, __) => const ProfilVeGizlilikEkrani(),
      ),
      GoRoute(
        path: UygulamaRotalari.temaStudyosu,
        builder: (_, __) => const TemaStudyosuEkrani(),
      ),
      GoRoute(
        path: '/settings/ai-theme',
        builder: (_, __) => const AiTemaStudyosuEkrani(),
      ),
      GoRoute(
        path: '/settings/storage',
        builder: (_, __) => const DepolamaMedyaAyarlariEkrani(),
      ),
      GoRoute(
        path: '/settings/notifications',
        builder: (_, __) => const BildirimAyarlariEkrani(),
      ),
    ],
  );
});
