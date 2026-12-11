import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 9 — Alt Tartışma (Thread) Ekranı (`/rooms/:roomId/thread/:rootMsgId`).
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
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Alt Tartışma', style: TextStyle(fontSize: 16)),
      ),
      govde: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: CamKart(
              cocuk: Row(
                children: [
                  Container(width: 3, height: 32, color: t.anaVurgu),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Ana mesaj altındaki odaklanmış konu tartışması',
                      style: TextStyle(color: t.anaMetin, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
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
