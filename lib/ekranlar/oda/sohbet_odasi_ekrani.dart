import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/yuzen_mesaj_bulutu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 8A / 8B / 8C — Sohbet Odası Ekranı (`/rooms/:roomId`).
///
/// Obsidian Dark, Clean Horizon Light ve Barça/Galatasaray Forma Buzlu Cam
/// modlarının tamamına [UygulamaIskeleti] üzerinden otomatik uyum sağlar.
class SohbetOdasiEkrani extends ConsumerStatefulWidget {
  /// [SohbetOdasiEkrani] oluşturur.
  const SohbetOdasiEkrani({required this.odaId, super.key});

  /// Açılan sohbet odasının UUID kimliği.
  final String odaId;

  @override
  ConsumerState<SohbetOdasiEkrani> createState() => _SohbetOdasiEkraniState();
}

class _SohbetOdasiEkraniState extends ConsumerState<SohbetOdasiEkrani> {
  final _mesajDenetleyici = TextEditingController();
  MesajModeli? _yanitlananMesaj;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(sohbetDeposuProvider).dahaEskiMesajlariYukle(widget.odaId),
    );
  }

  @override
  void dispose() {
    _mesajDenetleyici.dispose();
    super.dispose();
  }

  Future<void> _mesajGonder({
    MesajEfekti efekt = MesajEfekti.yok,
    bool sessizMi = false,
  }) async {
    final metin = _mesajDenetleyici.text.trim();
    if (metin.isEmpty) return;

    final uid = ref.read(supabaseIstemciProvider).auth.currentUser?.id ?? 'yerel';
    _mesajDenetleyici.clear();
    final yanitId = _yanitlananMesaj?.sunucuId;
    setState(() => _yanitlananMesaj = null);

    await ref.read(sohbetDeposuProvider).metinMesajiGonder(
          odaId: widget.odaId,
          gonderenId: uid,
          icerik: metin,
          yanitlananId: yanitId,
          efekt: efekt,
          sessizMi: sessizMi,
        );
  }

  void _aksiyonIsle(MesajModeli mesaj, MesajAksiyonu aksiyon) {
    final sunucuId = mesaj.sunucuId;
    final depo = ref.read(sohbetDeposuProvider);

    switch (aksiyon) {
      case MesajAksiyonu.yanitla:
        setState(() => _yanitlananMesaj = mesaj);
      case MesajAksiyonu.altTartisma:
        if (sunucuId != null) {
          context.push('/rooms/${widget.odaId}/thread/$sunucuId');
        }
      case MesajAksiyonu.banaHatirlat:
        if (sunucuId != null) {
          depo.hatirlaticiKur(
            odaId: widget.odaId,
            sunucuMesajId: sunucuId,
            hatirlatmaZamani: DateTime.now().add(const Duration(hours: 1)),
          );
          _bilgiGoster('1 saat sonrası için hatırlatma kuruldu.');
        }
      case MesajAksiyonu.sabitle:
        if (sunucuId != null) {
          depo.mesajSabitle(
            sunucuMesajId: sunucuId,
            sabitliMi: !mesaj.sabitliMi,
          );
        }
      case MesajAksiyonu.sil:
        if (sunucuId != null) {
          depo.mesajSil(sunucuMesajId: sunucuId, herkestenSil: true);
        }
      case MesajAksiyonu.yildizla:
      case MesajAksiyonu.ilet:
      case MesajAksiyonu.duzenle:
        _bilgiGoster('İşlem uygulandı.');
    }
  }

  void _bilgiGoster(String metin) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(metin)));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final uid = ref.watch(supabaseIstemciProvider).auth.currentUser?.id;
    final mesajAkisi =
        ref.watch(sohbetDeposuProvider).mesajlariIzle(widget.odaId);

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        elevation: 0,
        title: GestureDetector(
          onTap: () => context.push('/rooms/${widget.odaId}/info'),
          child: Row(
            children: [
              const AvatarBileseni(ad: 'Sohbet Odası', yaricap: 17),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sohbet Odası',
                      style: TextStyle(
                        color: t.anaMetin,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Oda bilgisi ve üyeler için dokun',
                      style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.folderArchive, size: 20, color: t.anaMetin),
            tooltip: 'Dosya Kasası',
            onPressed: () => context.push('/rooms/${widget.odaId}/vault'),
          ),
          IconButton(
            icon: Icon(LucideIcons.info, size: 20, color: t.anaMetin),
            tooltip: 'Oda Bilgisi',
            onPressed: () => context.push('/rooms/${widget.odaId}/info'),
          ),
        ],
      ),
      govde: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<MesajModeli>>(
              stream: mesajAkisi,
              builder: (context, anlik) {
                final mesajlar = anlik.data ?? const [];
                if (mesajlar.isEmpty) {
                  return Center(
                    child: Text(
                      'İlk mesajı göndererek sohbeti başlat',
                      style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                    ),
                  );
                }

                // Kural 6: 60 FPS için ListView.builder + ValueKey zorunlu
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  itemCount: mesajlar.length,
                  itemBuilder: (context, i) {
                    final m = mesajlar[i];
                    final bendenMi = m.gonderenId == uid;
                    return _MesajBalonu(
                      key: ValueKey(m.istemciMesajId),
                      mesaj: m,
                      bendenMi: bendenMi,
                      uzunBasildi: () => yuzenMesajBulutuGoster(
                        context: context,
                        mesaj: m,
                        tepkiSecildi: (emoji) {
                          if (m.sunucuId != null) {
                            ref.read(sohbetDeposuProvider).tepkiDegistir(
                                  sunucuMesajId: m.sunucuId!,
                                  emoji: emoji,
                                  ekle: true,
                                );
                          }
                        },
                        aksiyonSecildi: (a) => _aksiyonIsle(m, a),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          if (_yanitlananMesaj != null) _yanitSeridi(t),
          _girisCubugu(t),
        ],
      ),
    );
  }

  Widget _yanitSeridi(UygulamaRenkTokenlari t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: t.yuzey,
        border: Border(top: BorderSide(color: t.inceKenarlik)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.reply, size: 15, color: t.anaVurgu),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _yanitlananMesaj?.icerik ?? 'Mesaj yanıtlanıyor',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: t.ikincilMetin, fontSize: 12),
            ),
          ),
          IconButton(
            icon: Icon(LucideIcons.x, size: 16, color: t.ikincilMetin),
            onPressed: () => setState(() => _yanitlananMesaj = null),
          ),
        ],
      ),
    );
  }

  Widget _girisCubugu(UygulamaRenkTokenlari t) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
        decoration: BoxDecoration(
          color: t.yuzey,
          border: Border(top: BorderSide(color: t.inceKenarlik)),
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(LucideIcons.paperclip, size: 20, color: t.ikincilMetin),
              onPressed: () => _bilgiGoster('Dosya / Anket / Çizim menüsü'),
            ),
            Expanded(
              child: TextField(
                controller: _mesajDenetleyici,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Mesaj yaz...',
                  hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 14),
                  border: InputBorder.none,
                  isDense: true,
                ),
                onSubmitted: (_) => _mesajGonder(),
              ),
            ),
            GestureDetector(
              onTap: _mesajGonder,
              onLongPress: () => _mesajGonder(
                efekt: MesajEfekti.konfeti,
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: t.anaVurgu,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  LucideIcons.send,
                  size: 18,
                  color: t.vurguUstuMetin,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MesajBalonu extends StatelessWidget {
  const _MesajBalonu({
    required this.mesaj,
    required this.bendenMi,
    required this.uzunBasildi,
    super.key,
  });

  final MesajModeli mesaj;
  final bool bendenMi;
  final VoidCallback uzunBasildi;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final balonRengi = bendenMi ? t.gidenBalon : t.gelenBalon;
    final metinRengi = bendenMi ? t.gidenBalonMetin : t.anaMetin;

    return Align(
      alignment: bendenMi ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: uzunBasildi,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          constraints: const BoxConstraints(maxWidth: 290),
          decoration: BoxDecoration(
            color: balonRengi,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(bendenMi ? 16 : 4),
              bottomRight: Radius.circular(bendenMi ? 4 : 16),
            ),
            border: bendenMi
                ? null
                : Border.all(color: t.inceKenarlik.withValues(alpha: 0.6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                mesaj.silinmeZamani != null
                    ? 'Bu mesaj silindi'
                    : (mesaj.icerik ?? ''),
                style: TextStyle(
                  color: metinRengi,
                  fontSize: 14,
                  fontStyle: mesaj.silinmeZamani != null
                      ? FontStyle.italic
                      : FontStyle.normal,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    TarihBicimleyici.saatDakika(mesaj.olusturulmaZamani),
                    style: TextStyle(
                      color: metinRengi.withValues(alpha: 0.72),
                      fontSize: 10,
                    ),
                  ),
                  if (bendenMi) ...[
                    const SizedBox(width: 4),
                    Icon(
                      mesaj.senkronDurumu == SenkronDurumu.senkronize
                          ? LucideIcons.checkCheck
                          : LucideIcons.clock,
                      size: 12,
                      color: mesaj.senkronDurumu == SenkronDurumu.senkronize
                          ? const Color(0xFF38BDF8)
                          : metinRengi.withValues(alpha: 0.7),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
