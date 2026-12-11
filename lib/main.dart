import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/go_router_yapilandirma.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Uygulamanın başlangıç noktası.
///
/// Kural 15: İş mantığı `lib/ozellikler/` & `lib/cekirdek/` sınıflarında,
/// tüm Stitch ekranları ise `lib/ekranlar/` klasöründe GoRouter üzerinden bağlıdır.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('tr_TR');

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

  runApp(
    const ProviderScope(
      child: SohbetUygulamasi(),
    ),
  );
}

/// Uygulamanın kök widget'ı — GoRouter, kişisel tema ve Türkçe yerelleştirme.
class SohbetUygulamasi extends ConsumerWidget {
  /// [SohbetUygulamasi] oluşturur.
  const SohbetUygulamasi({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aktifTema = ref.watch(temaDenetleyiciProvider);
    final yonlendirici = ref.watch(uygulamaYonlendiriciProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Sohbet',
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [Locale('tr', 'TR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: TemaDenetleyici.materialTemaUret(aktifTema),
      routerConfig: yonlendirici,
    );
  }
}
