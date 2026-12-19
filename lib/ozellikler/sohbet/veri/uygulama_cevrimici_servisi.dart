import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Uygulamayı ön planda açık tutan kullanıcıların canlı Presence takibi.
///
/// Yeşil çevrimiçi noktası yalnızca uygulamayı şu an açık tutan kullanıcılar
/// için görünür; uygulama arka plana alındığında veya kapatıldığında `untrack`
/// edilerek nokta anında kaldırılır.
class UygulamaCevrimiciServisi {
  /// [UygulamaCevrimiciServisi] oluşturur.
  UygulamaCevrimiciServisi({required SupabaseClient istemci})
      : _istemci = istemci;

  final SupabaseClient _istemci;
  final _akisDenetleyici = StreamController<Set<String>>.broadcast();

  RealtimeChannel? _kanal;
  String? _kullaniciId;
  bool _aboneOlundu = false;
  Set<String> _cevrimiciKullanicilar = const {};

  /// Şu an uygulamayı açık tutan kullanıcı kimlikleri.
  Set<String> get cevrimiciKullanicilar => _cevrimiciKullanicilar;

  /// Çevrimiçi kullanıcı kümesi değiştikçe yayın yapan akış.
  Stream<Set<String>> get akisi => _akisDenetleyici.stream;

  /// Genel çevrimiçi kanalına bağlanır ve kullanıcıyı ön planda işaretler.
  void baglan(String kullaniciId) {
    if (_kullaniciId == kullaniciId && _kanal != null) {
      unawaited(onPlanaGeldi());
      return;
    }

    _kullaniciId = kullaniciId;
    unawaited(_kanaliKaldir());

    final kanal = _istemci.channel(
      'uygulama:cevrimici',
      opts: const RealtimeChannelConfig(self: true),
    );
    _kanal = kanal;

    kanal.onPresenceSync((_) {
      final durumlar = kanal.presenceState();
      final yeni = <String>{};
      for (final grup in durumlar) {
        for (final p in grup.presences) {
          final uid = p.payload['user_id'] as String?;
          if (uid != null && uid.isNotEmpty) {
            yeni.add(uid);
          }
        }
      }
      _cevrimiciKullanicilar = Set<String>.unmodifiable(yeni);
      if (!_akisDenetleyici.isClosed) {
        _akisDenetleyici.add(_cevrimiciKullanicilar);
      }
    }).subscribe((durum, [_]) async {
      if (durum == RealtimeSubscribeStatus.subscribed) {
        _aboneOlundu = true;
        await onPlanaGeldi();
      } else if (durum == RealtimeSubscribeStatus.closed) {
        _aboneOlundu = false;
      }
    });
  }

  /// Uygulama ön plana döndüğünde kullanıcıyı çevrimiçi olarak işaretler.
  Future<void> onPlanaGeldi() async {
    final kanal = _kanal;
    final uid = _kullaniciId;
    if (kanal == null || uid == null || !_aboneOlundu) return;
    try {
      await kanal.track({
        'user_id': uid,
        'online_at': DateTime.now().toIso8601String(),
      });
    } on Object {
      // Ağ kesintisinde sessizce geç.
    }
  }

  /// Uygulama arka plana geçtiğinde veya kapatıldığında çevrimiçi işaretini kaldırır.
  Future<void> arkaPlanaGecti() async {
    final kanal = _kanal;
    if (kanal == null || !_aboneOlundu) return;
    try {
      await kanal.untrack();
    } on Object {
      // Sessizce geç.
    }
  }

  Future<void> _kanaliKaldir() async {
    final kanal = _kanal;
    _kanal = null;
    _aboneOlundu = false;
    if (kanal != null) {
      try {
        await kanal.untrack();
      } on Object {
        // Sessizce geç.
      }
      try {
        await _istemci.removeChannel(kanal);
      } on Object {
        // Sessizce geç.
      }
    }
  }

  /// Oturum kapatıldığında kanalı tamamen sonlandırır.
  Future<void> kapat() async {
    _kullaniciId = null;
    await _kanaliKaldir();
    _cevrimiciKullanicilar = const {};
    if (!_akisDenetleyici.isClosed) {
      _akisDenetleyici.add(_cevrimiciKullanicilar);
    }
  }
}
