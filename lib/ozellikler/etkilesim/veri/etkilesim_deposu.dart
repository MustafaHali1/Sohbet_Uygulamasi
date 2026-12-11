import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/istemci_kimlik_uretici.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// M5 — Anket & Quiz, Ortak Kontrol Listesi ve Etkinlik / RSVP Deposu.
class EtkilesimDeposu {
  /// [EtkilesimDeposu] oluşturur.
  const EtkilesimDeposu(
    this._istemci, {
    IstemciKimlikUretici kimlikUretici = const IstemciKimlikUretici(),
  }) : _kimlikUretici = kimlikUretici;

  final SupabaseClient _istemci;
  final IstemciKimlikUretici _kimlikUretici;

  /// Odaya yeni bir Anket veya Quiz kartı gönderir.
  Future<Sonuc<String>> anketOlustur({
    required String odaId,
    required String soru,
    required List<String> secenekler,
    bool quizModuMu = false,
    int? dogruSecenekIndeksi,
    bool cokluSecimMi = false,
    bool anonimMi = false,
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
              'is_quiz': quizModuMu,
              'allow_multiple': cokluSecimMi,
              'is_anonymous': anonimMi,
              if (quizModuMu && dogruSecenekIndeksi != null)
                'correct_option_id': 'opt_$dogruSecenekIndeksi',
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

  /// Anket / Quiz veya Etkinlik RSVP (`yes`, `maybe`, `no`) oyu kullanır.
  Future<Sonuc<void>> oyKullan({
    required String mesajId,
    required String secenekId,
    required bool tekSecimMi,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      if (tekSecimMi) {
        await _istemci
            .from('interactive_votes')
            .delete()
            .eq('message_id', mesajId)
            .eq('user_id', uid);
      }

      await _istemci.from('interactive_votes').upsert({
        'message_id': mesajId,
        'user_id': uid,
        'option_id': secenekId,
      });
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odaya canlı Ortak Kontrol Listesi kartı oluşturur.
  Future<Sonuc<String>> ortakKontrolListesiOlustur({
    required String odaId,
    required String baslik,
    required List<String> maddeler,
    bool uyelerMaddeEkleyebilirMi = true,
  }) async {
    if (baslik.trim().isEmpty || maddeler.isEmpty) {
      return const Basarisiz(
        DogrulamaHatasi('Liste başlığı ve en az 1 madde gereklidir.'),
      );
    }

    try {
      final uid = _istemci.auth.currentUser?.id;
      if (uid == null) return const Basarisiz(KimlikHatasi());

      final mesaj = await _istemci
          .from('messages')
          .insert({
            'client_message_id': _kimlikUretici.yeniKimlikUret(),
            'room_id': odaId,
            'sender_id': uid,
            'type': 'checklist',
            'content': baslik.trim(),
            'metadata': {
              'title': baslik.trim(),
              'allow_member_add': uyelerMaddeEkleyebilirMi,
            },
          })
          .select('id')
          .single();

      final mesajId = mesaj['id'] as String;
      await _istemci.from('checklist_items').insert([
        for (var i = 0; i < maddeler.length; i++)
          {
            'message_id': mesajId,
            'label': maddeler[i].trim(),
            'position': i,
            'updated_by': uid,
          },
      ]);
      return Basarili(mesajId);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Ortak kontrol listesindeki bir maddeyi tamamlandı/bekliyor işaretler.
  Future<Sonuc<void>> kontrolMaddesiGuncelle({
    required String maddeId,
    required bool tamamlandiMi,
  }) async {
    try {
      final uid = _istemci.auth.currentUser?.id;
      await _istemci.from('checklist_items').update({
        'is_done': tamamlandiMi,
        'updated_by': uid,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', maddeId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Odaya canlı geri sayımlı Etkinlik & RSVP kartı gönderir.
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

  /// Bir kontrol listesi mesajının canlı maddelerini getirir.
  Future<Sonuc<List<Map<String, dynamic>>>> kontrolListesiMaddeleriniGetir(
    String mesajId,
  ) async {
    try {
      final satirlar = await _istemci
          .from('checklist_items')
          .select('id, label, is_done, position')
          .eq('message_id', mesajId)
          .order('position');
      return Basarili(
        (satirlar as List<dynamic>).cast<Map<String, dynamic>>(),
      );
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Bir anket veya etkinlik mesajının seçenek bazlı oy sayılarını döner.
  Future<Sonuc<Map<String, int>>> oyOzetiniGetir(String mesajId) async {
    try {
      final satirlar = await _istemci
          .from('interactive_votes')
          .select('option_id')
          .eq('message_id', mesajId);
      final sayim = <String, int>{};
      for (final s
          in (satirlar as List<dynamic>).cast<Map<String, dynamic>>()) {
        final opt = s['option_id'] as String;
        sayim[opt] = (sayim[opt] ?? 0) + 1;
      }
      return Basarili(sayim);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }
}
