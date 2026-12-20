import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/ag_erisim_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/bildirim/bildirim_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/avatar_yukleme_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/dosya_indirme_ve_acma_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/medya_gorunurlugu_yoneticisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/r2_dosya_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/ses_ve_video_notu_motoru.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/tus_yukleme_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/rehber/rehber_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/senkronizasyon_motoru.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/ozellikler/ayarlar/veri/ayarlar_ve_ai_tema_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/dosya_kasasi/veri/dosya_kasasi_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/etkilesim/veri/etkilesim_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/veri/supabase_kimlik_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/veri/supabase_oda_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/veri/realtime_oda_yoneticisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/veri/supabase_sohbet_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/veri/uygulama_cevrimici_servisi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Tüm `lib/ekranlar/` Stitch ekranlarının tek satırda (`ref.read(...)`)
/// erişeceği merkezi Riverpod bağımlılık enjeksiyonu (DI) sağlayıcıları.
///
/// Kural 15: Ekranlar hiçbir zaman doğrudan `Supabase.instance.client`
/// çağırmaz; buradaki hazır depo ve servis sağlayıcılarını kullanır.

final uygulamaVeritabaniProvider = Provider<UygulamaVeritabani>((ref) {
  final db = UygulamaVeritabani();
  ref.onDispose(db.close);
  return db;
});

final supabaseIstemciProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final guvenliDepoProvider = Provider<GuvenliDepo>((ref) {
  return const GuvenliDepo();
});

final agErisimServisiProvider = Provider<AgErisimServisi>((ref) {
  return AgErisimServisi();
});

final rehberServisiProvider = Provider<RehberServisi>((ref) {
  return RehberServisi();
});

final bildirimServisiProvider = Provider<BildirimServisi>((ref) {
  return BildirimServisi(istemci: ref.watch(supabaseIstemciProvider));
});

final uygulamaCevrimiciServisiProvider =
    Provider<UygulamaCevrimiciServisi>((ref) {
  return UygulamaCevrimiciServisi(istemci: ref.watch(supabaseIstemciProvider));
});

final cevrimiciKullanicilarProvider = StreamProvider<Set<String>>((ref) async* {
  final servis = ref.watch(uygulamaCevrimiciServisiProvider);
  yield servis.cevrimiciKullanicilar;
  yield* servis.akisi;
});

final dmKarsiKullanicilarProvider =
    StreamProvider<Map<String, String>>((ref) async* {
  final depo = ref.watch(odaDeposuProvider);
  yield depo.dmKarsiKullanicilar;
  yield* depo.dmKarsiKullanicilarAkisi;
});

final senkronizasyonMotoruProvider = Provider<SenkronizasyonMotoru>((ref) {
  return SenkronizasyonMotoru(
    veritabani: ref.watch(uygulamaVeritabaniProvider),
    gonderici: SupabaseUzakSenkronGonderici(ref.watch(supabaseIstemciProvider)),
    cevrimiciKontrolu: () => ref.read(agErisimServisiProvider).cevrimiciMi(),
  );
});

final kimlikDeposuProvider = Provider<SupabaseKimlikDeposu>((ref) {
  return SupabaseKimlikDeposu(
    istemci: ref.watch(supabaseIstemciProvider),
    yerelVeritabani: ref.watch(uygulamaVeritabaniProvider),
    guvenliDepo: ref.watch(guvenliDepoProvider),
    fcmTokenTemizleyici: () =>
        ref.read(bildirimServisiProvider).cikistaTokeniSil(),
  );
});

final odaDeposuProvider = Provider<SupabaseOdaDeposu>((ref) {
  return SupabaseOdaDeposu(
    istemci: ref.watch(supabaseIstemciProvider),
    yerelVeritabani: ref.watch(uygulamaVeritabaniProvider),
    rehberServisi: ref.watch(rehberServisiProvider),
  );
});

final sohbetDeposuProvider = Provider<SupabaseSohbetDeposu>((ref) {
  return SupabaseSohbetDeposu(
    istemci: ref.watch(supabaseIstemciProvider),
    yerelVeritabani: ref.watch(uygulamaVeritabaniProvider),
    senkronizasyonMotoru: ref.watch(senkronizasyonMotoruProvider),
  );
});

final realtimeOdaYoneticisiProvider =
    Provider.autoDispose<RealtimeOdaYoneticisi>((ref) {
  final yonetici = RealtimeOdaYoneticisi(
    istemci: ref.watch(supabaseIstemciProvider),
  );
  ref.onDispose(yonetici.odadanAyril);
  return yonetici;
});

final dosyaKasasiDeposuProvider = Provider<DosyaKasasiDeposu>((ref) {
  return DosyaKasasiDeposu(ref.watch(supabaseIstemciProvider));
});

final etkilesimDeposuProvider = Provider<EtkilesimDeposu>((ref) {
  return EtkilesimDeposu(ref.watch(supabaseIstemciProvider));
});

final ayarlarVeAiTemaDeposuProvider = Provider<AyarlarVeAiTemaDeposu>((ref) {
  return AyarlarVeAiTemaDeposu(ref.watch(supabaseIstemciProvider));
});

final tusYuklemeServisiProvider = Provider<TusYuklemeServisi>((ref) {
  return TusYuklemeServisi(supabaseUrl: OrtamDegiskenleri.supabaseUrl);
});

final avatarYuklemeServisiProvider = Provider<AvatarYuklemeServisi>((ref) {
  return AvatarYuklemeServisi(ref.watch(supabaseIstemciProvider));
});

final r2DosyaServisiProvider = Provider<R2DosyaServisi>((ref) {
  return R2DosyaServisi(
    istemci: ref.watch(supabaseIstemciProvider),
    tusYedek: ref.watch(tusYuklemeServisiProvider),
  );
});

final dosyaIndirmeVeAcmaProvider = Provider<DosyaIndirmeVeAcmaServisi>((ref) {
  return DosyaIndirmeVeAcmaServisi(
    r2Servisi: ref.watch(r2DosyaServisiProvider),
    onbellek: ref.watch(ozelMedyaOnbellekProvider),
  );
});

final ozelMedyaOnbellekProvider = Provider<OzelMedyaOnbellekYoneticisi>((ref) {
  return OzelMedyaOnbellekYoneticisi();
});

final medyaGorunurluguProvider = Provider<MedyaGorunurluguYoneticisi>((ref) {
  return const MedyaGorunurluguYoneticisi();
});

final genelMedyaOynaticiProvider = Provider<GenelMedyaOynaticiYoneticisi>((ref) {
  final oynatici = GenelMedyaOynaticiYoneticisi();
  ref.onDispose(oynatici.kapat);
  return oynatici;
});
