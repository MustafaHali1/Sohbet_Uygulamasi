import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Bölüm 10.1'de tanımlanan 4 Android bildirim kanalı sabitleri.
abstract final class BildirimKanallari {
  static const String birebir = 'channel_direct_messages';
  static const String grup = 'channel_group_messages';
  static const String bahsetme = 'channel_mentions';
  static const String hatirlatma = 'channel_reminders';
}

/// Ön plan bildirim bastırma ve Deep Link rota üretici saf mantık sınıfı.
abstract final class BildirimKararMotoru {
  /// Kullanıcı zaten ilgili odadaysa ön plan banner'ını bastırır (`false`).
  static bool onPlandaGosterilsinMi({
    required String? aktifOdaId,
    required String? gelenOdaId,
  }) {
    if (gelenOdaId == null || gelenOdaId.isEmpty) return true;
    return aktifOdaId != gelenOdaId;
  }

  /// FCM `data` yükünden GoRouter Deep Link yolunu üretir.
  static String? derinBaglantiYoluUret(Map<String, dynamic> veri) {
    final acikRota = veri['route'] as String?;
    if (acikRota != null && acikRota.isNotEmpty) {
      return acikRota;
    }
    final odaId = veri['room_id'] as String?;
    if (odaId == null || odaId.isEmpty) return null;
    final mesajId = veri['message_id'] as String?;
    return UygulamaRotalari.oda(odaId, mesajId: mesajId);
  }
}

/// M7 — FCM HTTP v1 İstemci Bildirim, 4 Kanal ve Token Hijyeni Servisi.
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

  /// Kullanıcının o an açık tuttuğu sohbet odası (ön plan bastırma için).
  String? aktifOdaId;

  /// 4 Android bildirim kanalını oluşturur ve token senkronunu başlatır.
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
        final yol = yanit.payload;
        if (yol != null && yol.isNotEmpty) {
          derinBaglantiAc(yol);
        }
      },
    );

    await _androidKanallariniOlustur();

    final fcm = FirebaseMessaging.instance;
    await fcm.requestPermission();
    await cihazTokeniniSenkronizeEt();

    fcm.onTokenRefresh.listen((yeniToken) {
      _tokeniSunucuyaYaz(yeniToken);
    });

    // Ön plan (Foreground) bildirim yakalayıcı
    FirebaseMessaging.onMessage.listen((mesaj) {
      final gelenOda = mesaj.data['room_id'] as String?;
      if (!BildirimKararMotoru.onPlandaGosterilsinMi(
        aktifOdaId: aktifOdaId,
        gelenOdaId: gelenOda,
      )) {
        return;
      }

      final kanalId =
          (mesaj.data['channel_id'] as String?) ?? BildirimKanallari.grup;
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(mesaj.data);

      _yerelBildirimler.show(
        mesaj.hashCode,
        mesaj.notification?.title ?? 'Yeni Bildirim',
        mesaj.notification?.body ?? 'Yeni mesaj',
        NotificationDetails(
          android: AndroidNotificationDetails(
            kanalId,
            'Sohbet Bildirimleri',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: yol,
      );
    });

    // Arka plan (Background) bildirime tıklama
    FirebaseMessaging.onMessageOpenedApp.listen((mesaj) {
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(mesaj.data);
      if (yol != null) derinBaglantiAc(yol);
    });

    // Kapalı (Terminated) uygulamada bildirime tıklama
    final ilkMesaj = await fcm.getInitialMessage();
    if (ilkMesaj != null) {
      final yol = BildirimKararMotoru.derinBaglantiYoluUret(ilkMesaj.data);
      if (yol != null) derinBaglantiAc(yol);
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
    ];

    for (final k in kanallar) {
      await androidEklenti.createNotificationChannel(k);
    }
  }
}
