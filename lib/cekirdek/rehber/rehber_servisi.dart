import 'package:flutter_contacts/flutter_contacts.dart';

/// Telefon rehberindeki kayıtlı kişileri telefon numarasına göre eşleştirip
/// kullanıcının rehberine kaydettiği adı çözen servis.
///
/// Sadece telefon rehberinde kayıtlı numaralar için ad döndürür; rehberde
/// olmayan kişiler için `null` döner ve uygulamadaki profil adı korunur.
class RehberServisi {
  final Map<String, String> _numaraAdHaritasi = {};
  bool _yuklendi = false;
  bool _izinIstendi = false;

  /// Telefon rehberini okuyup numara -> kayıtlı ad haritasını günceller.
  ///
  /// [izinIste] `true` ise ve izin henüz istenmediyse kullanıcıdan rehber izni
  /// talep eder. İzin verilmezse sessizce boş harita ile devam eder.
  Future<void> rehberiYukle({
    bool izinIste = false,
    bool zorlaYenile = false,
  }) async {
    if (_yuklendi && !zorlaYenile) return;
    try {
      var durum = await FlutterContacts.permissions.check(PermissionType.read);
      final izinVar = durum == PermissionStatus.granted ||
          durum == PermissionStatus.limited;
      if (!izinVar) {
        if (!izinIste || _izinIstendi) return;
        _izinIstendi = true;
        durum = await FlutterContacts.permissions.request(PermissionType.read);
        if (durum != PermissionStatus.granted &&
            durum != PermissionStatus.limited) {
          return;
        }
      }

      final kisiler = await FlutterContacts.getAll(
        properties: {ContactProperty.name, ContactProperty.phone},
      );
      _numaraAdHaritasi.clear();
      for (final kisi in kisiler) {
        final ad = kisi.displayName?.trim() ?? '';
        if (ad.isEmpty) continue;
        for (final tel in kisi.phones) {
          for (final anahtar in _anahtarlariUret(tel.normalizedNumber)) {
            _numaraAdHaritasi.putIfAbsent(anahtar, () => ad);
          }
          for (final anahtar in _anahtarlariUret(tel.number)) {
            _numaraAdHaritasi.putIfAbsent(anahtar, () => ad);
          }
        }
      }
      _yuklendi = true;
    } on Object {
      // Test ortamı veya desteklenmeyen platformda sessizce devam et.
    }
  }

  /// Verilen telefon numarası kullanıcının telefon rehberinde kayıtlıysa
  /// rehberdeki kayıtlı adını döndürür; değilse `null` döner.
  String? rehberAdiGetir(String? telefon) {
    if (telefon == null || telefon.trim().isEmpty || _numaraAdHaritasi.isEmpty) {
      return null;
    }
    for (final anahtar in _anahtarlariUret(telefon)) {
      final ad = _numaraAdHaritasi[anahtar];
      if (ad != null && ad.isNotEmpty) return ad;
    }
    return null;
  }

  /// Telefon numarası rehberde varsa rehberdeki adı, yoksa [varsayilanAd]ı döner.
  String gorunenAdiCoz({
    required String varsayilanAd,
    String? telefon,
  }) {
    return rehberAdiGetir(telefon) ?? varsayilanAd;
  }

  List<String> _anahtarlariUret(String? ham) {
    if (ham == null || ham.isEmpty) return const [];
    final rakamlar = ham.replaceAll(RegExp(r'\D'), '');
    if (rakamlar.isEmpty) return const [];
    if (rakamlar.length >= 10) {
      return [rakamlar, rakamlar.substring(rakamlar.length - 10)];
    }
    return [rakamlar];
  }
}
