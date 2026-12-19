import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/istemci_kimlik_uretici.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Bir anket veya etkinlik mesajının canlı oy özeti ve oy verenler haritası.
class EtkilesimOyDurumu {
  /// [EtkilesimOyDurumu] oluşturur.
  const EtkilesimOyDurumu({
    required this.sayimlar,
    required this.benimSecimlerim,
    required this.oyVerenler,
  });

  final Map<String, int> sayimlar;
  final Set<String> benimSecimlerim;
  final Map<String, List<OyVerenKisi>> oyVerenler;
}

/// Anket/Etkinlik seçeneğine oy veren tekil üye bilgisi.
class OyVerenKisi {
  /// [OyVerenKisi] oluşturur.
  const OyVerenKisi({
    required this.kullaniciId,
    required this.gorunenAd,
    required this.kullaniciAdi,
    this.avatarUrl,
  });

  final String kullaniciId;
  final String gorunenAd;
  final String kullaniciAdi;
  final String? avatarUrl;
}

/// M5 — WhatsApp Tarzı Anket ve Etkinlik / RSVP Deposu.
class EtkilesimDeposu {
  /// [EtkilesimDeposu] oluşturur.
  const EtkilesimDeposu(
    this._istemci, {
    IstemciKimlikUretici kimlikUretici = const IstemciKimlikUretici(),
  }) : _kimlikUretici = kimlikUretici;

  final SupabaseClient _istemci;
  final IstemciKimlikUretici _kimlikUretici;

  /// Odaya WhatsApp tarzı yeni bir Anket kartı gönderir.
  Future<Sonuc<String>> anketOlustur({
    required String odaId,
    required String soru,
    required List<String> secenekler,
    bool cokluSecimMi = true,
  }) async {
    if (soru.trim().isEmpty || secenekler.length < 2) {
      return const Basarisiz(
        DogrulamaHatasi('Anket için soru ve en az 2 seçenek gereklidir.'),
      );
    }

    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final hazirSecenekler = [
        for (var i = 0; i < secenekler.length; i++)
          {'id': 'opt_$i', 'text': secenekler[i].trim()},
      ];

      final satir = await _istemci
          .from('messages')
          .insert({
            'client_message_id': _kimlikUretici.yeniKimlikUret(),
            'room_id': odaId,
            'sender_id': uid,
            'type': 'poll',
            'content': soru.trim(),
            'metadata': {
              'question': soru.trim(),
              'allow_multiple': cokluSecimMi,
              'options': hazirSecenekler,
            },
          })
          .select('id')
          .single();
      return Basarili(satir['id'] as String);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Anket veya Etkinlik RSVP (`yes`, `maybe`, `no`) oyu kullanır / geri çeker.
  Future<Sonuc<void>> oyKullan({
    required String mesajId,
    required String secenekId,
    required bool tekSecimMi,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final mevcut = await _istemci
          .from('interactive_votes')
          .select('option_id')
          .eq('message_id', mesajId)
          .eq('user_id', uid);

      final mevcutSecimler = (mevcut as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((e) => e['option_id'] as String)
          .toSet();

      if (mevcutSecimler.contains(secenekId)) {
        await _istemci
            .from('interactive_votes')
            .delete()
            .eq('message_id', mesajId)
            .eq('user_id', uid)
            .eq('option_id', secenekId);
        return const Basarili(null);
      }

      if (tekSecimMi && mevcutSecimler.isNotEmpty) {
        await _istemci
            .from('interactive_votes')
            .delete()
            .eq('message_id', mesajId)
            .eq('user_id', uid);
      }

      await _istemci.from('interactive_votes').insert({
        'message_id': mesajId,
        'user_id': uid,
        'option_id': secenekId,
      });
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odaya WhatsApp tarzı Etkinlik kartı gönderir.
  Future<Sonuc<String>> etkinlikOlustur({
    required String odaId,
    required String baslik,
    required DateTime baslangicZamani,
    String konum = '',
    String aciklama = '',
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final satir = await _istemci
          .from('messages')
          .insert({
            'client_message_id': _kimlikUretici.yeniKimlikUret(),
            'room_id': odaId,
            'sender_id': uid,
            'type': 'event',
            'content': baslik.trim(),
            'metadata': {
              'title': baslik.trim(),
              'starts_at': baslangicZamani.toUtc().toIso8601String(),
              'location': konum.trim(),
              'description': aciklama.trim(),
            },
          })
          .select('id')
          .single();
      return Basarili(satir['id'] as String);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Anket veya etkinlik mesajının canlı oy sayılarını, benim seçimlerimi ve
  /// oy veren kullanıcı listesini döner.
  Future<Sonuc<EtkilesimOyDurumu>> oyDurumunuGetir(String mesajId) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      final satirlar = await _istemci
          .from('interactive_votes')
          .select(
            'option_id, user_id, profiles(display_name, username, avatar_url)',
          )
          .eq('message_id', mesajId);

      final sayimlar = <String, int>{};
      final benim = <String>{};
      final verenler = <String, List<OyVerenKisi>>{};

      for (final s
          in (satirlar as List<dynamic>).cast<Map<String, dynamic>>()) {
        final opt = s['option_id'] as String;
        final voterId = s['user_id'] as String;
        final p = (s['profiles'] as Map<String, dynamic>?) ?? const {};
        sayimlar[opt] = (sayimlar[opt] ?? 0) + 1;
        if (voterId == uid) benim.add(opt);

        verenler.putIfAbsent(opt, () => []).add(
              OyVerenKisi(
                kullaniciId: voterId,
                gorunenAd: (p['display_name'] as String?) ??
                    (p['username'] as String?) ??
                    'Üye',
                kullaniciAdi: (p['username'] as String?) ?? '',
                avatarUrl: p['avatar_url'] as String?,
              ),
            );
      }

      return Basarili(
        EtkilesimOyDurumu(
          sayimlar: sayimlar,
          benimSecimlerim: benim,
          oyVerenler: verenler,
        ),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }
}
