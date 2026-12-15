import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/zengin_mesaj_balonu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 9 — Canlı Alt Tartışma (Thread) Ekranı (`/rooms/:roomId/thread/:rootMsgId`).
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
  MesajModeli? _kokMesaj;
  List<MesajModeli> _yanitlar = const [];
  bool _yukleniyor = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(_yukle);
  }

  Future<void> _yukle() async {
    final s = await ref
        .read(sohbetDeposuProvider)
        .altTartismaMesajlariniGetir(widget.kokMesajId);
    if (!mounted) return;
    setState(() {
      _yukleniyor = false;
      if (s case Basarili<({MesajModeli? kok, List<MesajModeli> yanitlar})>(
        :final veri,
      )) {
        _kokMesaj = veri.kok;
        _yanitlar = veri.yanitlar;
      }
    });
  }

  @override
  void dispose() {
    _yanit.dispose();
    super.dispose();
  }

  Future<void> _gonder() async {
    final metin = _yanit.text.trim();
    if (metin.isEmpty) return;
    final uid = ref.read(supabaseIstemciProvider).auth.currentUser?.id ?? 'yerel';
    _yanit.clear();

    await ref.read(sohbetDeposuProvider).metinMesajiGonder(
          odaId: widget.odaId,
          gonderenId: uid,
          icerik: metin,
          altTartismaKokId: widget.kokMesajId,
        );
    await _yukle();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final uid = ref.watch(supabaseIstemciProvider).auth.currentUser?.id;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          'Alt Tartışma (${_yanitlar.length})',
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
                    height: 36,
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
                          'Ana Mesaj',
                          style: TextStyle(
                            color: t.anaVurgu,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _kokMesaj?.icerik ?? 'Ana mesaj yükleniyor...',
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
                          'Bu konuya ilk yanıtı sen yaz',
                          style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                        ),
                      )
                    : RefreshIndicator(
                        color: t.anaVurgu,
                        onRefresh: _yukle,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          itemCount: _yanitlar.length,
                          itemBuilder: (_, i) {
                            final m = _yanitlar[i];
                            return ZenginMesajBalonu(
                              key: ValueKey(m.istemciMesajId),
                              mesaj: m,
                              bendenMi: m.gonderenId == uid,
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
                        hintText: 'Bu konuya yanıt yaz...',
                        hintStyle: TextStyle(color: t.ikincilMetin),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => unawaited(_gonder()),
                    ),
                  ),
                  IconButton(
                    icon: Icon(LucideIcons.send, color: t.anaVurgu, size: 18),
                    onPressed: _gonder,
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
