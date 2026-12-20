import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/onay_penceresi.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 7 — Canlı Yıldızlı Mesajlar veya Arşivlenmiş Sohbetler Ekranı.
class YildizliVeArsivEkrani extends ConsumerStatefulWidget {
  /// [YildizliVeArsivEkrani] oluşturur.
  const YildizliVeArsivEkrani({required this.arsivModu, super.key});

  /// `true` ise Arşivlenmiş Sohbetler, `false` ise Yıldızlı Mesajlar açılır.
  final bool arsivModu;

  @override
  ConsumerState<YildizliVeArsivEkrani> createState() =>
      _YildizliVeArsivEkraniState();
}

class _YildizliVeArsivEkraniState extends ConsumerState<YildizliVeArsivEkrani> {
  List<Map<String, dynamic>> _yildizlilar = const [];
  bool _yukleniyor = true;

  @override
  void initState() {
    super.initState();
    if (!widget.arsivModu) {
      Future.microtask(_yildizlilariYukle);
    } else {
      _yukleniyor = false;
    }
  }

  Future<void> _yildizlilariYukle() async {
    final sonuc =
        await ref.read(sohbetDeposuProvider).yildizliMesajlariGetir();
    if (!mounted) return;
    setState(() {
      _yukleniyor = false;
      if (sonuc case Basarili<List<Map<String, dynamic>>>(:final veri)) {
        _yildizlilar = veri;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          widget.arsivModu
              ? context.metinler.archivedChatsTitle
              : context.metinler.starredMessagesTitle,
          style: const TextStyle(fontSize: 16),
        ),
      ),
      govde: widget.arsivModu ? _arsivListesi(t) : _yildizliListesi(t),
    );
  }

  Widget _arsivListesi(UygulamaRenkTokenlari t) {
    return StreamBuilder<List<OdaModeli>>(
      stream: ref.watch(odaDeposuProvider).odalariIzle(arsivli: true),
      builder: (context, anlik) {
        final liste = anlik.data ?? const [];
        if (liste.isEmpty) {
          return Center(
            child: CamKart(
              cocuk: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.archive, size: 32, color: t.ikincilMetin),
                  const SizedBox(height: 10),
                  Text(
                    context.metinler.noArchivedChats,
                    style: TextStyle(color: t.anaMetin, fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(14),
          itemCount: liste.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final oda = liste[i];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => context.push(UygulamaRotalari.oda(oda.id)),
              child: CamKart(
                cocuk: Row(
                  children: [
                    AvatarBileseni(ad: oda.ad, yaricap: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        oda.ad,
                        style: TextStyle(
                          color: t.anaMetin,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        LucideIcons.archiveRestore,
                        size: 18,
                        color: t.anaVurgu,
                      ),
                      tooltip: context.metinler.unarchiveChatAction,
                      onPressed: () => _arsivdenCikar(oda),
                    ),
                    Icon(
                      LucideIcons.chevronRight,
                      size: 18,
                      color: t.ikincilMetin,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _arsivdenCikar(OdaModeli oda) async {
    final metinler = context.metinler;
    final onay = await onayPenceresiAc(
      context,
      baslik: metinler.confirmUnarchiveTitle,
      aciklama: metinler.confirmUnarchiveBody,
      ikon: LucideIcons.archiveRestore,
    );
    if (!onay || !mounted) return;
    await ref.read(odaDeposuProvider).uyelikTercihleriniGuncelle(
          odaId: oda.id,
          arsivliMi: false,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(metinler.chatUnarchivedMsg)),
      );
    }
  }

  Widget _yildizliListesi(UygulamaRenkTokenlari t) {
    if (_yukleniyor) {
      return Center(child: CircularProgressIndicator(color: t.anaVurgu));
    }
    if (_yildizlilar.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: CamKart(
            cocuk: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.star, size: 34, color: t.rozetVurgu),
                const SizedBox(height: 12),
                Text(
                  context.metinler.noStarredMessages,
                  style: TextStyle(
                    color: t.anaMetin,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.metinler.starredEmptySubtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: t.ikincilMetin, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: t.anaVurgu,
      onRefresh: _yildizlilariYukle,
      child: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: _yildizlilar.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final kayit = _yildizlilar[i];
          final mesaj = (kayit['messages'] as Map<String, dynamic>?) ?? const {};
          final odaId = mesaj['room_id'] as String?;
          final icerik = (mesaj['content'] as String?) ??
              context.metinler.mediaOrSpecialMessage;
          final tarih = DateTime.tryParse(
            (mesaj['created_at'] as String?) ?? '',
          );

          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: odaId == null
                ? null
                : () => context.push(UygulamaRotalari.oda(odaId)),
            child: CamKart(
              cocuk: Row(
                children: [
                  Icon(LucideIcons.star, size: 18, color: t.rozetVurgu),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          icerik,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: t.anaMetin,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (tarih != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            TarihBicimleyici.tamTarihSaat(tarih),
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 11),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    LucideIcons.chevronRight,
                    size: 17,
                    color: t.ikincilMetin,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
