import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Tek merkezli Android bildirim kanalları (6 kanal).
abstract final class BildirimKanallari {
  static const String birebir = 'channel_direct_messages';
  static const String grup = 'channel_group_messages';
  static const String bahsetme = 'channel_mentions';
  static const String hatirlatma = 'channel_reminders';
  static const String tepkiler = 'channel_reactions';
  static const String davetler = 'channel_invitations';

  /// Çoklu oda Android bildirim grubu anahtarı.
  static const String grupAnahtari = 'sohbet_gruplanmis_bildirimler';

  /// Özet (summary) bildirim kimliği.
  static const int ozetKimligi = 0;

  /// Bildirim aksiyon buton kimlikleri.
  static const String aksiyonOkundu = 'action_mark_read';
  static const String aksiyonYanitla = 'action_inline_reply';
}

/// Bildirim ön plan bastırma, çoklu oda kimliği ve Deep Link karar motoru.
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

  /// Her oda veya davet kutusu için birbirini ezmeyen benzersiz bildirim ID'si üretir.
  static int odaBildirimKimligi(String? odaId, String? rota) {
    if (rota == UygulamaRotalari.istekler) return 900001;
    if (odaId == null || odaId.isEmpty) return 900002;
    return (odaId.hashCode & 0x7FFFFFFF).clamp(1, 0x7FFFFFFF);
  }
}

/// Aynı odadan gelen ardışık mesajları Android InboxStyle olarak biriktirir.
class OdaBildirimTamponu {
  final Map<int, List<String>> _satirlar = {};
  final Map<int, String> _basliklar = {};

  /// Odaya yeni bir bildirim satırı ekler ve güncel listeyi döner (en fazla 6 satır).
  List<String> satirEkle({
    required int bildirimId,
    required String baslik,
    required String metin,
  }) {
    _basliklar[bildirimId] = baslik;
    final mevcut = _satirlar.putIfAbsent(bildirimId, () => []);
    mevcut.add(metin);
    if (mevcut.length > 6) {
      mevcut.removeAt(0);
    }
    return List.unmodifiable(mevcut);
  }

  /// Kullanıcı odayı açtığında veya bildirimi sildiğinde tamponu temizler.
  void temizle(int bildirimId) {
    _satirlar.remove(bildirimId);
    _basliklar.remove(bildirimId);
  }

  /// Aktif bekleyen tüm oda bildirimlerinin özet satırlarını döner.
  List<String> get ozetSatirlari => [
        for (final id in _satirlar.keys)
          if ((_satirlar[id] ?? const []).isNotEmpty)
            '${_basliklar[id] ?? 'Sohbet'}: ${_satirlar[id]!.last}',
      ];

  /// Aktif bildirim bulunan farklı oda sayısı.
  int get aktifOdaSayisi => _satirlar.length;
}
