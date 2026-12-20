import 'package:flutter_contacts/flutter_contacts.dart';

/// Telefon rehberindeki kayıtlı kişileri telefon numarasına göre eşleştirip
/// kullanıcının rehberine kaydettiği adı çözen servis.
///
/// Sadece telefon rehberinde kayıtlı numaralar için ad döndürür; rehberde
/// olmayan kişiler için `null` döner ve uygulamadaki profil adı korunur.
class RehberServisi {
  final Map<String, String> _numaraAdHaritasi = {};
  final List<({String ad, List<String> numaralar})> _kayitliKisiler = [];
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
      _kayitliKisiler.clear();
      for (final kisi in kisiler) {
        final ad = kisi.displayName?.trim() ?? '';
        if (ad.isEmpty) continue;
        final kisiNumaralari = <String>{};
        for (final tel in kisi.phones) {
          for (final aday in _e164AdaylariUret(
            tel.normalizedNumber,
            tel.number,
          )) {
            kisiNumaralari.add(aday);
          }
          for (final anahtar in _anahtarlariUret(tel.normalizedNumber)) {
            _numaraAdHaritasi.putIfAbsent(anahtar, () => ad);
          }
          for (final anahtar in _anahtarlariUret(tel.number)) {
            _numaraAdHaritasi.putIfAbsent(anahtar, () => ad);
          }
        }
        if (kisiNumaralari.isNotEmpty) {
          _kayitliKisiler.add((ad: ad, numaralar: kisiNumaralari.toList()));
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

  /// Telefon rehberindeki kayıtlı adlarda [sorgu] geçen kişilerin olası
  /// telefon numaralarını döndürür (sunucuda 4. arama yolu olarak kullanılır).
  List<String> adaGoreTelefonlariBul(String sorgu, {int sinir = 6}) {
    final temiz = sorgu.trim().toLowerCase();
    if (temiz.length < 2 || _kayitliKisiler.isEmpty) return const [];

    final sonuc = <String>{};
    for (final kisi in _kayitliKisiler) {
      if (!kisi.ad.toLowerCase().contains(temiz)) continue;
      for (final numara in kisi.numaralar) {
        sonuc.add(numara);
        if (sonuc.length >= sinir) return sonuc.toList();
      }
    }
    return sonuc.toList();
  }

  List<String> _e164AdaylariUret(String? normalized, String raw) {
    final adaylar = <String>{};
    final normTemiz = normalized?.trim() ?? '';
    if (normTemiz.isNotEmpty) {
      adaylar.add(normTemiz);
    }
    final rakamlar = raw.replaceAll(RegExp(r'\D'), '');
    if (rakamlar.isNotEmpty) {
      if (raw.trim().startsWith('+')) {
        adaylar.add('+$rakamlar');
      } else if (rakamlar.startsWith('0') && rakamlar.length == 11) {
        adaylar.add('+90${rakamlar.substring(1)}');
      } else if (rakamlar.length >= 10) {
        adaylar.add('+$rakamlar');
      }
    }
    return adaylar.toList();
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
