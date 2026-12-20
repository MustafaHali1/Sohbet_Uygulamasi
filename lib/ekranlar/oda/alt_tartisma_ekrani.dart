import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/zengin_mesaj_balonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Ekran 9 — Canlı Realtime Alt Tartışma (Thread) Ekranı.
///
/// Kök mesajı, canlı Realtime yanıt akışını ve her yanıtta gönderen adı +
/// PP + kişi etiketini gösterir.
class AltTartismaEkrani extends ConsumerStatefulWidget {
  /// [AltTartismaEkrani] oluşturur.
  const AltTartismaEkrani({
    required this.odaId,
    required this.kokMesajId,
    super.key,
  });

  final String odaId;
  final String kokMesajId;

  @override
  ConsumerState<AltTartismaEkrani> createState() => _AltTartismaEkraniState();
}

class _AltTartismaEkraniState extends ConsumerState<AltTartismaEkrani> {
  final _yanit = TextEditingController();
  final _kaydirma = ScrollController();

  MesajModeli? _kokMesaj;
  List<MesajModeli> _yanitlar = const [];
  Map<String, OdaUyesiModeli> _uyeHaritasi = const {};
  RealtimeChannel? _kanal;
  bool _yukleniyor = true;
  bool _gonderiliyor = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_baslat);
  }

  Future<void> _baslat() async {
    await _yukle();
    _realtimeBagla();
  }

  Future<void> _yukle() async {
    final sonuclar = await Future.wait([
      ref
          .read(sohbetDeposuProvider)
          .altTartismaMesajlariniGetir(widget.kokMesajId),
      ref.read(odaDeposuProvider).odaUyeleriniGetir(widget.odaId),
    ]);
    if (!mounted) return;
    setState(() {
      _yukleniyor = false;
      if (sonuclar[0]
          case Basarili<({MesajModeli? kok, List<MesajModeli> yanitlar})>(
        :final veri,
      )) {
        _kokMesaj = veri.kok;
        _yanitlar = veri.yanitlar;
      }
      if (sonuclar[1] case Basarili<List<OdaUyesiModeli>>(:final veri)) {
        _uyeHaritasi = {for (final u in veri) u.kullaniciId: u};
      }
    });
    _enAltaKaydir();
  }

  void _realtimeBagla() {
    final istemci = ref.read(supabaseIstemciProvider);
    final depo = ref.read(sohbetDeposuProvider);

    _kanal = istemci.channel('thread:${widget.kokMesajId}')
      ..onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'messages',
        filter: PostgresChangeFilter(
          type: PostgresChangeFilterType.eq,
          column: 'thread_root_id',
          value: widget.kokMesajId,
        ),
        callback: (payload) {
          if (!mounted) return;
          final gelen = depo.sunucuSatirindanMesaj(payload.newRecord);
          final zatenVar = _yanitlar.any((m) => m.sunucuId == gelen.sunucuId);
          if (!zatenVar) {
            setState(() => _yanitlar = [..._yanitlar, gelen]);
            _enAltaKaydir();
          }
        },
      )
      ..subscribe();
  }

  void _enAltaKaydir() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_kaydirma.hasClients) {
        _kaydirma.animateTo(
          _kaydirma.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    if (_kanal != null) {
      unawaited(ref.read(supabaseIstemciProvider).removeChannel(_kanal!));
    }
    _yanit.dispose();
    _kaydirma.dispose();
    super.dispose();
  }

  Future<void> _gonder() async {
    final metin = _yanit.text.trim();
    if (metin.isEmpty || _gonderiliyor) return;
    setState(() => _gonderiliyor = true);
    _yanit.clear();

    try {
      final sonuc = await ref.read(sohbetDeposuProvider).altTartismaYanitiGonder(
            odaId: widget.odaId,
            kokMesajId: widget.kokMesajId,
            icerik: metin,
          );
      if (!mounted) return;
      switch (sonuc) {
        case Basarili<MesajModeli>(:final veri):
          if (!_yanitlar.any((m) => m.sunucuId == veri.sunucuId)) {
            setState(() => _yanitlar = [..._yanitlar, veri]);
          }
          _enAltaKaydir();
        case Basarisiz<MesajModeli>(:final hata):
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(hata.kullaniciMesaji)),
          );
      }
    } finally {
      if (mounted) setState(() => _gonderiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final uid = ref.watch(supabaseIstemciProvider).auth.currentUser?.id;
    final kokUye =
        _kokMesaj != null ? _uyeHaritasi[_kokMesaj!.gonderenId] : null;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          '${context.metinler.threadTitle} (${_yanitlar.length})',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.refreshCw, size: 18, color: t.anaMetin),
            onPressed: _yukle,
          ),
        ],
      ),
      govde: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: CamKart(
              cocuk: Row(
                children: [
                  Container(
                    width: 3,
                    height: 38,
                    decoration: BoxDecoration(
                      color: t.anaVurgu,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          kokUye != null
                              ? context.metinler.mainMessageByAuthor(kokUye.gorunenAd)
                              : context.metinler.mainMessageLabel,
                          style: TextStyle(
                            color: t.anaVurgu,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _kokMesaj?.icerik ??
                              context.metinler.threadEmptySubtitle,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: t.anaMetin, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _yukleniyor
                ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
                : _yanitlar.isEmpty
                    ? Center(
                        child: Text(
                          context.metinler.firstReplyPrompt,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                        ),
                      )
                    : RefreshIndicator(
                        color: t.anaVurgu,
                        onRefresh: _yukle,
                        child: ListView.builder(
                          controller: _kaydirma,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          itemCount: _yanitlar.length,
                          itemBuilder: (_, i) {
                            final m = _yanitlar[i];
                            final uye = _uyeHaritasi[m.gonderenId];
                            return ZenginMesajBalonu(
                              key: ValueKey(m.istemciMesajId),
                              mesaj: m,
                              bendenMi: m.gonderenId == uid,
                              gonderenAdi: uye?.gorunenAd,
                              gonderenAvatarUrl: uye?.avatarUrl,
                              gonderenEtiketi: uye?.etiketMetni,
                              gonderenEtiketRenkHex: uye?.etiketRenkHex,
                              uzunBasildi: () {},
                            );
                          },
                        ),
                      ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: t.yuzey,
                border: Border(top: BorderSide(color: t.inceKenarlik)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _yanit,
                      style: TextStyle(color: t.anaMetin, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: context.metinler.threadInputHint,
                        hintStyle: TextStyle(color: t.ikincilMetin),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => unawaited(_gonder()),
                    ),
                  ),
                  IconButton(
                    icon: _gonderiliyor
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: t.anaVurgu,
                            ),
                          )
                        : Icon(LucideIcons.send, color: t.anaVurgu, size: 18),
                    onPressed: _gonderiliyor ? null : _gonder,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
