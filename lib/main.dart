import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';

/// Uygulamanın başlangıç noktası.
///
/// Kural 15: İş mantığı tamamen sınıflarda (servis/depo/denetleyici) yer alır;
/// Stitch ekranları hazırlandıkça buradaki yönlendiriciye bağlanacaktır.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('tr_TR');

  runApp(
    const ProviderScope(
      child: SohbetUygulamasi(),
    ),
  );
}

/// Uygulamanın kök widget'ı — kişisel temayı ve Türkçe yerelleştirmeyi uygular.
class SohbetUygulamasi extends ConsumerWidget {
  /// [SohbetUygulamasi] oluşturur.
  const SohbetUygulamasi({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aktifTema = ref.watch(temaDenetleyiciProvider);

    return MaterialApp(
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
      home: const _AltyapiHazirKabugu(),
    );
  }
}

/// Stitch ekranları gelene kadar tema ve arka plan motorunu doğrulayan kabuk.
class _AltyapiHazirKabugu extends StatelessWidget {
  const _AltyapiHazirKabugu();

  @override
  Widget build(BuildContext context) {
    return const UygulamaIskeleti(
      govde: Center(
        child: Text('Sohbet — Altyapı Hazırlanıyor'),
      ),
    );
  }
}
