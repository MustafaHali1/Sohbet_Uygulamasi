import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/l10n/app_localizations.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/sunum/uygulama_kilidi_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/dil/dil_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/go_router_yapilandirma.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Uygulamanın başlangıç noktası.
///
/// Kural 15: İş mantığı `lib/ozellikler/` & `lib/cekirdek/` sınıflarında,
/// tüm Stitch ekranları ise `lib/ekranlar/` klasöründe GoRouter üzerinden bağlıdır.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();

  // Firebase (yalnızca FCM bildirim altyapısı)
  try {
    await Firebase.initializeApp();
    UygulamaLoglayici.bilgi(
      'Firebase FCM altyapısı başarıyla başlatıldı.',
      kaynak: 'main',
    );
  } on Object catch (e) {
    UygulamaLoglayici.uyari(
      'Firebase başlatılamadı (test veya eksik yapılandırma): $e',
      kaynak: 'main',
    );
  }

  // --dart-define-from-file=env.json ile değerler verildiyse Supabase'i başlat
  if (OrtamDegiskenleri.bulutYapilandirildiMi) {
    await Supabase.initialize(
      url: OrtamDegiskenleri.supabaseUrl,
      publishableKey: OrtamDegiskenleri.supabaseAnonKey,
    );
    UygulamaLoglayici.bilgi(
      'Supabase PKCE oturum bağlantısı başarıyla başlatıldı.',
      kaynak: 'main',
    );
  }

  final kilitAktif = await biyometrikKilitBayraginiOku();
  final kayitliTema = await kayitliTemayiDosyadanOku();

  runApp(
    ProviderScope(
      overrides: [
        baslangicBiyometrikKilitProvider.overrideWithValue(kilitAktif),
        baslangicTemasiProvider.overrideWithValue(kayitliTema),
      ],
      child: const SohbetUygulamasi(),
    ),
  );
}

/// Uygulamanın kök widget'ı — GoRouter, kişisel tema, FCM başlatıcı ve Türkçe
/// yerelleştirme.
class SohbetUygulamasi extends ConsumerStatefulWidget {
  /// [SohbetUygulamasi] oluşturur.
  const SohbetUygulamasi({super.key});

  @override
  ConsumerState<SohbetUygulamasi> createState() => _SohbetUygulamasiState();
}

class _SohbetUygulamasiState extends ConsumerState<SohbetUygulamasi>
    with WidgetsBindingObserver {
  StreamSubscription<AuthState>? _oturumAboneligi;
  bool _bildirimBaslatildi = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(() async {
      await ref.read(uygulamaKilidiProvider.notifier).kayitliKilidiYukle();
      await ref.read(dilDenetleyiciProvider.notifier).kayitliDiliYukle();
    });
    if (OrtamDegiskenleri.bulutYapilandirildiMi) {
      Future.microtask(_bildirimTetikleyicisiniBagla);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final kilit = ref.read(uygulamaKilidiProvider.notifier);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached) {
      kilit.arkaPlanaGecti();
      if (OrtamDegiskenleri.bulutYapilandirildiMi) {
        unawaited(
          ref.read(uygulamaCevrimiciServisiProvider).arkaPlanaGecti(),
        );
      }
    } else if (state == AppLifecycleState.resumed) {
      kilit.onPlanaDondu();
      if (OrtamDegiskenleri.bulutYapilandirildiMi) {
        unawaited(
          ref.read(uygulamaCevrimiciServisiProvider).onPlanaGeldi(),
        );
      }
    }
  }

  void _bildirimTetikleyicisiniBagla() {
    final auth = ref.read(supabaseIstemciProvider).auth;
    if (auth.currentSession != null) {
      _bildirimiBaslat();
    }
    _oturumAboneligi = auth.onAuthStateChange.listen((durum) {
      if (durum.session != null && !_bildirimBaslatildi) {
        _bildirimiBaslat();
      } else if (durum.event == AuthChangeEvent.signedOut) {
        _bildirimBaslatildi = false;
        unawaited(ref.read(uygulamaCevrimiciServisiProvider).kapat());
      }
    });
  }

  void _bildirimiBaslat() {
    if (_bildirimBaslatildi) return;
    _bildirimBaslatildi = true;
    final uid = ref.read(supabaseIstemciProvider).auth.currentUser?.id;
    if (uid != null) {
      ref.read(uygulamaCevrimiciServisiProvider).baglan(uid);
    }
    final yonlendirici = ref.read(uygulamaYonlendiriciProvider);
    unawaited(
      ref.read(bildirimServisiProvider).baslat(
        derinBaglantiAc: (yol) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            yonlendirici.go(yol);
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_oturumAboneligi?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aktifTema = ref.watch(temaDenetleyiciProvider);
    final dilDurumu = ref.watch(dilDenetleyiciProvider);
    final yonlendirici = ref.watch(uygulamaYonlendiriciProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Sohbet',
      locale: dilDurumu.seciliLocale,
      supportedLocales: UygulamaMetinleri.supportedLocales,
      localizationsDelegates: UygulamaMetinleri.localizationsDelegates,
      localeResolutionCallback: DilDenetleyici.cihazDiliniCoz,
      theme: TemaDenetleyici.materialTemaUret(aktifTema),
      routerConfig: yonlendirici,
    );
  }
}
