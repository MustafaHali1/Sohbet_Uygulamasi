import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:sohbet_uygulamasi/cekirdek/bildirim/bildirim_olay_haritasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

export 'package:sohbet_uygulamasi/cekirdek/bildirim/bildirim_olay_haritasi.dart';

/// Uygulama tamamen kapalıyken/arka plandayken gelen FCM verilerini yakalar
/// ve mesaj cihaza ulaştığı anda sunucuya teslim alındı (`delivered_at`) yazar.
@pragma('vm:entry-point')
Future<void> firebaseArkaPlanBildirimIsleyici(RemoteMessage mesaj) async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    final odaId = mesaj.data['room_id'] as String?;
    if (odaId != null &&
        odaId.isNotEmpty &&
        OrtamDegiskenleri.supabaseUrl.isNotEmpty &&
        OrtamDegiskenleri.supabaseAnonKey.isNotEmpty) {
      SupabaseClient? istemci;
      try {
        istemci = Supabase.instance.client;
      } on Object {
        await Supabase.initialize(
          url: OrtamDegiskenleri.supabaseUrl,
          publishableKey: OrtamDegiskenleri.supabaseAnonKey,
        );
        istemci = Supabase.instance.client;
      }
      if (istemci.auth.currentSession?.isExpired ?? false) {
        try {
          await istemci.auth.refreshSession();
        } on Object catch (e) {
          UygulamaLoglayici.uyari(
            'Arka plan oturum yenileme hatası: $e',
            kaynak: 'BildirimServisi',
          );
        }
      }
      if (istemci.auth.currentUser != null) {
        await istemci.rpc<int>(
          'rpc_mark_messages_delivered',
          params: {'p_room_id': odaId},
        );
      }
    }

    // Data-only FCM mesajlarında bildirimi arka plan izolatından göster
    if (mesaj.notification == null &&
        (mesaj.data['title'] != null || mesaj.data['body'] != null)) {
      final yerel = FlutterLocalNotificationsPlugin();
      await yerel.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(),
        ),
      );
      final kanalId =
          (mesaj.data['channel_id'] as String?) ?? BildirimKanallari.grup;
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(mesaj.data);
      final bildirimId = BildirimKararMotoru.odaBildirimKimligi(odaId, yol);
      final baslik = (mesaj.data['title'] as String?) ?? 'Sohbet';
      final govde = (mesaj.data['body'] as String?) ?? 'Yeni bildirim';
      final zamanMs =
          int.tryParse('${mesaj.data['timestamp_ms'] ?? ''}') ??
              DateTime.now().millisecondsSinceEpoch;
      final paketPayload =
          jsonEncode({'route': yol ?? '', 'room_id': odaId ?? ''});
      await yerel.show(
        bildirimId,
        baslik,
        govde,
        NotificationDetails(
          android: AndroidNotificationDetails(
            kanalId,
            'Sohbet Bildirimleri',
            importance: Importance.high,
            priority: Priority.high,
            when: zamanMs,
            groupKey: BildirimKanallari.grupAnahtari,
          ),
        ),
        payload: paketPayload,
      );
    }

    UygulamaLoglayici.bilgi(
      'Arka plan bildirimi alındı: ${mesaj.data['type'] ?? 'message'}',
      kaynak: 'BildirimArkaPlan',
    );
  } on Object {
    // Arka plan izolatında sessizce devam et.
  }
}

/// Tek Merkezli Bildirim Servisi — 6 Android Kanalı, Çoklu Oda Sıralama,
/// Okundu/Yanıtla Aksiyonları ve FCM Token Hijyeni.
class BildirimServisi {
  /// [BildirimServisi] oluşturur.
  BildirimServisi({
    required SupabaseClient istemci,
    FlutterLocalNotificationsPlugin? yerelBildirimler,
  })  : _istemci = istemci,
        _yerelBildirimler =
            yerelBildirimler ?? FlutterLocalNotificationsPlugin();

  final SupabaseClient _istemci;
  final FlutterLocalNotificationsPlugin _yerelBildirimler;
  final OdaBildirimTamponu _tampon = OdaBildirimTamponu();

  /// Kullanıcının o an açık tuttuğu sohbet odası (ön plan bastırma için).
  String? aktifOdaId;

  /// Bildirim sistemini, 6 kanalı, aksiyon dinleyicilerini ve FCM'i başlatır.
  Future<void> baslat({
    required void Function(String hedefYol) derinBaglantiAc,
  }) async {
    const androidBaslangic =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosBaslangic = DarwinInitializationSettings();

    await _yerelBildirimler.initialize(
      const InitializationSettings(
        android: androidBaslangic,
        iOS: iosBaslangic,
      ),
      onDidReceiveNotificationResponse: (yanit) {
        _aksiyonYanitiniIsle(yanit, derinBaglantiAc);
      },
    );

    await _androidKanallariniOlustur();
    await _fcmDinleyicileriniBagla(derinBaglantiAc);

    // Uygulama yerel bildirimden soğuk başlatıldıysa ilgili rotayı hemen aç
    final baslatmaDetayi =
        await _yerelBildirimler.getNotificationAppLaunchDetails();
    final baslatmaYaniti = baslatmaDetayi?.notificationResponse;
    if ((baslatmaDetayi?.didNotificationLaunchApp ?? false) &&
        baslatmaYaniti != null) {
      await _aksiyonYanitiniIsle(baslatmaYaniti, derinBaglantiAc);
    }
  }

  Future<void> _fcmDinleyicileriniBagla(
    void Function(String hedefYol) derinBaglantiAc,
  ) async {
    final fcm = FirebaseMessaging.instance;

    // Tıklama ve ön plan dinleyicilerini ağ/izin beklemeden HEMEN bağla
    FirebaseMessaging.onBackgroundMessage(firebaseArkaPlanBildirimIsleyici);

    FirebaseMessaging.onMessage.listen(_onPlanBildiriminiIsle);

    FirebaseMessaging.onMessageOpenedApp.listen((mesaj) {
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(mesaj.data);
      if (yol != null) derinBaglantiAc(yol);
    });

    final ilkMesaj = await fcm.getInitialMessage();
    if (ilkMesaj != null) {
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(ilkMesaj.data);
      if (yol != null) derinBaglantiAc(yol);
    }

    await fcm.requestPermission();
    await cihazTokeniniSenkronizeEt();
    fcm.onTokenRefresh.listen(_tokeniSunucuyaYaz);
  }

  void _onPlanBildiriminiIsle(RemoteMessage mesaj) {
    final gelenOda = mesaj.data['room_id'] as String?;
    if (gelenOda != null && gelenOda.isNotEmpty) {
      unawaited(
        _istemci
            .rpc<int>(
              'rpc_mark_messages_delivered',
              params: {'p_room_id': gelenOda},
            )
            .catchError((_) => 0),
      );
    }
    if (!BildirimKararMotoru.onPlandaGosterilsinMi(
      aktifOdaId: aktifOdaId,
      gelenOdaId: gelenOda,
    )) {
      return;
    }

    final kanalId =
        (mesaj.data['channel_id'] as String?) ?? BildirimKanallari.grup;
    final yol = BildirimKararMotoru.derinBaglantiYoluUret(mesaj.data);
    final baslik =
        mesaj.notification?.title ?? (mesaj.data['title'] as String?) ?? 'Sohbet';
    final govde =
        mesaj.notification?.body ?? (mesaj.data['body'] as String?) ?? 'Yeni bildirim';
    final bildirimId = BildirimKararMotoru.odaBildirimKimligi(gelenOda, yol);
    final zamanMs =
        int.tryParse('${mesaj.data['timestamp_ms'] ?? ''}') ??
            DateTime.now().millisecondsSinceEpoch;

    final satirlar = _tampon.satirEkle(
      bildirimId: bildirimId,
      baslik: baslik,
      metin: govde,
    );

    final paketPayload = jsonEncode({'route': yol ?? '', 'room_id': gelenOda ?? ''});
    final aksiyonlar = _mesajAksiyonlari(gelenOda);

    _yerelBildirimler.show(
      bildirimId,
      baslik,
      govde,
      NotificationDetails(
        android: AndroidNotificationDetails(
          kanalId,
          'Sohbet Bildirimleri',
          importance: Importance.high,
          priority: Priority.high,
          when: zamanMs,
          groupKey: BildirimKanallari.grupAnahtari,
          styleInformation: satirlar.length > 1
              ? InboxStyleInformation(
                  satirlar,
                  contentTitle: baslik,
                  summaryText: '${satirlar.length} yeni bildirim',
                )
              : null,
          actions: aksiyonlar,
        ),
      ),
      payload: paketPayload,
    );

    _ozetBildiriminiGuncelle();
  }

  List<AndroidNotificationAction>? _mesajAksiyonlari(String? odaId) {
    if (odaId == null || odaId.isEmpty) return null;
    return const [
      AndroidNotificationAction(
        BildirimKanallari.aksiyonOkundu,
        'Okundu İşaretle',
      ),
      AndroidNotificationAction(
        BildirimKanallari.aksiyonYanitla,
        'Yanıtla',
        inputs: [AndroidNotificationActionInput(label: 'Hızlı yanıt yaz...')],
      ),
    ];
  }

  void _ozetBildiriminiGuncelle() {
    if (_tampon.aktifOdaSayisi < 2) return;
    final ozetler = _tampon.ozetSatirlari;
    _yerelBildirimler.show(
      BildirimKanallari.ozetKimligi,
      'Sohbet',
      '${_tampon.aktifOdaSayisi} sohbetten yeni bildirim',
      NotificationDetails(
        android: AndroidNotificationDetails(
          BildirimKanallari.grup,
          'Grup Mesajları',
          groupKey: BildirimKanallari.grupAnahtari,
          setAsGroupSummary: true,
          styleInformation: InboxStyleInformation(
            ozetler,
            contentTitle: 'Sohbet (${_tampon.aktifOdaSayisi} sohbet)',
          ),
        ),
      ),
    );
  }

  Future<void> _aksiyonYanitiniIsle(
    NotificationResponse yanit,
    void Function(String hedefYol) derinBaglantiAc,
  ) async {
    final ham = yanit.payload;
    if (ham == null || ham.isEmpty) return;

    String? rota;
    String? odaId;
    if (ham.startsWith('{')) {
      final harita = jsonDecode(ham) as Map<String, dynamic>;
      rota = harita['route'] as String?;
      odaId = harita['room_id'] as String?;
    } else {
      rota = ham;
    }

    if (yanit.actionId == BildirimKanallari.aksiyonOkundu &&
        odaId != null &&
        odaId.isNotEmpty) {
      await _istemci.rpc<int>('rpc_mark_room_read', params: {'p_room_id': odaId});
      await odaBildirimleriniTemizle(odaId);
      return;
    }

    if (yanit.actionId == BildirimKanallari.aksiyonYanitla &&
        odaId != null &&
        odaId.isNotEmpty &&
        (yanit.input?.trim().isNotEmpty ?? false)) {
      final uid = _istemci.auth.currentUser?.id;
      if (uid != null) {
        await _istemci.from('messages').insert({
          'room_id': odaId,
          'sender_id': uid,
          'type': 'text',
          'content': yanit.input!.trim(),
        });
        await odaBildirimleriniTemizle(odaId);
      }
      return;
    }

    if (rota != null && rota.isNotEmpty) {
      if (odaId != null && odaId.isNotEmpty) {
        await odaBildirimleriniTemizle(odaId);
      }
      derinBaglantiAc(rota);
    }
  }

  /// Kullanıcı bir odayı açtığında o odaya ait bildirim kartını tepsiden siler.
  Future<void> odaBildirimleriniTemizle(String odaId) async {
    final id = BildirimKararMotoru.odaBildirimKimligi(odaId, null);
    _tampon.temizle(id);
    await _yerelBildirimler.cancel(id);
    if (_tampon.aktifOdaSayisi < 2) {
      await _yerelBildirimler.cancel(BildirimKanallari.ozetKimligi);
    }
  }

  /// Mevcut cihazın FCM token'ını `user_devices` tablosuna UPSERT eder.
  Future<void> cihazTokeniniSenkronizeEt() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) await _tokeniSunucuyaYaz(token);
    } on Object catch (e) {
      UygulamaLoglayici.uyari(
        'FCM token alınamadı (Firebase yapılandırmasını kontrol edin): $e',
        kaynak: 'BildirimServisi',
      );
    }
  }

  /// Kural 10: Çıkış (Logout) anında bu cihazın FCM token'ını sunucudan siler.
  Future<void> cikistaTokeniSil() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;
      await _istemci.from('user_devices').delete().eq('fcm_token', token);
    } on Object {
      // Çıkış akışını engellemez.
    }
  }

  Future<void> _tokeniSunucuyaYaz(String token) async {
    final uid = _istemci.auth.currentUser?.id;
    if (uid == null) return;
    await _istemci.from('user_devices').upsert(
      {
        'user_id': uid,
        'fcm_token': token,
        'platform': Platform.isIOS ? 'ios' : 'android',
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
      onConflict: 'fcm_token',
    );
  }

  Future<void> _androidKanallariniOlustur() async {
    final androidEklenti = _yerelBildirimler
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidEklenti == null) return;

    const kanallar = [
      AndroidNotificationChannel(
        BildirimKanallari.birebir,
        'Birebir Mesajlar',
        importance: Importance.max,
      ),
      AndroidNotificationChannel(
        BildirimKanallari.grup,
        'Grup Mesajları',
        importance: Importance.high,
      ),
      AndroidNotificationChannel(
        BildirimKanallari.bahsetme,
        'Bahsetmeler (@Mention)',
        importance: Importance.max,
      ),
      AndroidNotificationChannel(
        BildirimKanallari.hatirlatma,
        'Hatırlatmalar (Bana Hatırlat)',
        importance: Importance.max,
      ),
      AndroidNotificationChannel(
        BildirimKanallari.tepkiler,
        'Emoji Tepkileri',
      ),
      AndroidNotificationChannel(
        BildirimKanallari.davetler,
        'Davetler ve Katılım İstekleri',
        importance: Importance.high,
      ),
    ];

    for (final k in kanallar) {
      await androidEklenti.createNotificationChannel(k);
    }
  }
}
