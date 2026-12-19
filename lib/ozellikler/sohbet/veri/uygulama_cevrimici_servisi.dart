import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Uygulamayı ön planda açık tutan kullanıcıların canlı Presence takibi.
///
/// Yeşil çevrimiçi noktası yalnızca uygulamayı şu an açık tutan ve
/// gizlilik ayarından çevrimiçi görünürlüğünü kapatmamış kullanıcılar için
/// görünür; uygulama arka plana alındığında veya kapatıldığında `untrack`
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
  bool _onPlanda = true;
  bool _gorunurlukAcik = true;
  Set<String> _cevrimiciKullanicilar = const {};

  /// Şu an uygulamayı açık tutan kullanıcı kimlikleri.
  Set<String> get cevrimiciKullanicilar => _cevrimiciKullanicilar;

  /// Kullanıcının kendi çevrimiçi görünürlüğü açık mı?
  bool get gorunurlukAcik => _gorunurlukAcik;

  /// Çevrimiçi kullanıcı kümesi değiştikçe yayın yapan akış.
  Stream<Set<String>> get akisi => _akisDenetleyici.stream;

  /// Genel çevrimiçi kanalına bağlanır ve gizlilik ayarına göre kullanıcıyı işaretler.
  void baglan(String kullaniciId) {
    if (_kullaniciId == kullaniciId && _kanal != null) {
      unawaited(onPlanaGeldi());
      return;
    }

    _kullaniciId = kullaniciId;
    _onPlanda = true;
    unawaited(_gorunurluguSunucudanYukle(kullaniciId));
    unawaited(_kanaliKaldirVeBaglan(kullaniciId));
  }

  Future<void> _gorunurluguSunucudanYukle(String kullaniciId) async {
    try {
      final satir = await _istemci
          .from('user_preferences')
          .select('privacy_settings')
          .eq('user_id', kullaniciId)
          .maybeSingle();
      final gizlilik =
          (satir?['privacy_settings'] as Map<String, dynamic>?) ?? const {};
      final acik = (gizlilik['online_status_visible'] as bool?) ?? true;
      await gorunurlukGuncelle(acik);
    } on Object {
      // Varsayılan true kalır.
    }
  }

  Future<void> _kanaliKaldirVeBaglan(String kullaniciId) async {
    await _kanaliKaldir();
    if (_kullaniciId != kullaniciId) return;

    final kanal = _istemci.channel(
      'uygulama:cevrimici',
      opts: const RealtimeChannelConfig(self: true),
    );
    _kanal = kanal;

    kanal
        .onPresenceSync((_) => _presenceleriYayinla(kanal))
        .onPresenceJoin((_) => _presenceleriYayinla(kanal))
        .onPresenceLeave((_) => _presenceleriYayinla(kanal))
        .subscribe((durum, [_]) async {
      if (durum == RealtimeSubscribeStatus.subscribed) {
        _aboneOlundu = true;
        if (_onPlanda && _gorunurlukAcik) {
          await _trackEt();
        }
      } else if (durum == RealtimeSubscribeStatus.closed) {
        _aboneOlundu = false;
      }
    });
  }

  void _presenceleriYayinla(RealtimeChannel kanal) {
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
  }

  Future<void> _trackEt() async {
    final kanal = _kanal;
    final uid = _kullaniciId;
    if (kanal == null || uid == null || !_aboneOlundu) return;
    if (!_onPlanda || !_gorunurlukAcik) return;
    try {
      await kanal.track({
        'user_id': uid,
        'online_at': DateTime.now().toIso8601String(),
      });
    } on Object {
      // Ağ kesintisinde sessizce geç.
    }
  }

  /// Ayarlardan yeşil nokta görünürlüğü değiştirildiğinde anında uygular.
  Future<void> gorunurlukGuncelle(bool acik) async {
    _gorunurlukAcik = acik;
    if (acik && _onPlanda) {
      await _trackEt();
    } else {
      await _untrackEt();
    }
  }

  /// Uygulama ön plana döndüğünde (izin açıksa) kullanıcıyı çevrimiçi işaretler.
  Future<void> onPlanaGeldi() async {
    _onPlanda = true;
    await _trackEt();
  }

  /// Uygulama arka plana geçtiğinde veya kapatıldığında çevrimiçi işaretini kaldırır.
  Future<void> arkaPlanaGecti() async {
    _onPlanda = false;
    await _untrackEt();
  }

  Future<void> _untrackEt() async {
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
    _onPlanda = false;
    await _kanaliKaldir();
    _cevrimiciKullanicilar = const {};
    if (!_akisDenetleyici.isClosed) {
      _akisDenetleyici.add(_cevrimiciKullanicilar);
    }
  }
}
