import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 11 — Canlı Oda Bilgisi, Davet Kodu, Streak/XP/Rozetler, Üye Listesi
/// ve Kişi Etiketi (Member Tag) Düzenleyici.
class OdaBilgisiEkrani extends ConsumerStatefulWidget {
  /// [OdaBilgisiEkrani] oluşturur.
  const OdaBilgisiEkrani({required this.odaId, super.key});

  final String odaId;

  @override
  ConsumerState<OdaBilgisiEkrani> createState() => _OdaBilgisiEkraniState();
}

class _OdaBilgisiEkraniState extends ConsumerState<OdaBilgisiEkrani> {
  OdaModeli? _oda;
  List<OdaUyesiModeli> _uyeler = const [];
  List<OdaRozetiModeli> _rozetler = const [];
  bool _yukleniyor = true;
  bool _duyuruModu = false;
  bool _odaMedyaGorunurlugu = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_verileriYukle);
  }

  Future<void> _verileriYukle() async {
    final depo = ref.read(odaDeposuProvider);
    final sonuclar = await Future.wait([
      depo.odaDetayiGetir(widget.odaId),
      depo.odaUyeleriniGetir(widget.odaId),
      depo.odaRozetleriniGetir(widget.odaId),
    ]);
    if (!mounted) return;
    setState(() {
      if (sonuclar[0] case Basarili<OdaModeli>(:final veri)) {
        _oda = veri;
        _duyuruModu = veri.duyuruModuMu;
      }
      if (sonuclar[1] case Basarili<List<OdaUyesiModeli>>(:final veri)) {
        _uyeler = veri;
      }
      if (sonuclar[2] case Basarili<List<OdaRozetiModeli>>(:final veri)) {
        _rozetler = veri;
      }
      _yukleniyor = false;
    });
  }

  Future<void> _uyeEkleModaliniAc() async {
    final t = context.tokenlar;
    final aramaCtrl = TextEditingController();
    var sonuclar = <KullaniciProfili>[];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            18,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 18,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Odaya Üye Ekle',
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: aramaCtrl,
                autofocus: true,
                style: TextStyle(color: t.anaMetin, fontSize: 14),
                decoration: InputDecoration(
                  prefixIcon: Icon(LucideIcons.search, size: 18, color: t.ikincilMetin),
                  hintText: '@kullanici_adi, ad veya telefon ara...',
                  hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 13),
                  filled: true,
                  fillColor: t.yukseltilmisYuzey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (q) async {
                  final r = await ref.read(odaDeposuProvider).kullaniciAra(q);
                  if (r case Basarili<List<KullaniciProfili>>(:final veri)) {
                    setLocal(() => sonuclar = veri);
                  }
                },
              ),
              const SizedBox(height: 10),
              if (sonuclar.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'Aramak için en az 2 karakter yazın',
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                )
              else
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 240),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: sonuclar.length,
                    itemBuilder: (_, i) {
                      final k = sonuclar[i];
                      final zatenUye =
                          _uyeler.any((u) => u.kullaniciId == k.id);
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: AvatarBileseni(ad: k.gorunenAd, yaricap: 18),
                        title: Text(
                          k.gorunenAd,
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          '@${k.kullaniciAdi}',
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                        trailing: zatenUye
                            ? Text(
                                'Üye',
                                style: TextStyle(
                                  color: t.ikincilMetin,
                                  fontSize: 12,
                                ),
                              )
                            : FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: t.anaVurgu,
                                  foregroundColor: t.vurguUstuMetin,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                ),
                                onPressed: () async {
                                  final e = await ref
                                      .read(odaDeposuProvider)
                                      .odaUyesiEkle(
                                        odaId: widget.odaId,
                                        hedefKullaniciId: k.id,
                                      );
                                  if (ctx.mounted) Navigator.of(ctx).pop();
                                  if (!mounted) return;
                                  if (e case Basarisiz<void>(:final hata)) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(hata.kullaniciMesaji),
                                      ),
                                    );
                                  } else {
                                    await _verileriYukle();
                                    if (mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${k.gorunenAd} odaya eklendi.',
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                },
                                child: const Text('Ekle'),
                              ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    aramaCtrl.dispose();
  }

  Future<void> _etiketDuzenle(OdaUyesiModeli uye) async {
    final t = context.tokenlar;
    final ctrl = TextEditingController(text: uye.etiketMetni ?? '');
    var seciliRenk = uye.etiketRenkHex ?? '#6366F1';
    const renkler = ['#6366F1', '#10B981', '#F59E0B', '#EF4444', '#38BDF8'];

    final kaydedildi = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: t.yuzey,
          title: Text(
            '${uye.gorunenAd} — Kişi Etiketi',
            style: TextStyle(color: t.anaMetin, fontSize: 16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                maxLength: 24,
                style: TextStyle(color: t.anaMetin),
                decoration: InputDecoration(
                  hintText: 'Ör. Backend, Tasarımcı, Kaptan',
                  hintStyle: TextStyle(color: t.ikincilMetin),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final hex in renkler)
                    GestureDetector(
                      onTap: () => setLocal(() => seciliRenk = hex),
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: _hextenRenk(hex, t.anaVurgu),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: seciliRenk == hex
                                ? t.anaMetin
                                : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: t.anaVurgu),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );

    if (kaydedildi == true) {
      await ref.read(odaDeposuProvider).kisiEtiketiGuncelle(
            odaId: widget.odaId,
            hedefKullaniciId: uye.kullaniciId,
            etiketMetni: ctrl.text.trim().isEmpty ? null : ctrl.text.trim(),
            etiketRenkHex: seciliRenk,
          );
      await _verileriYukle();
    }
    ctrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final oda = _oda;
    final uid = ref.watch(supabaseIstemciProvider).auth.currentUser?.id;
    final benimUyelik =
        _uyeler.where((u) => u.kullaniciId == uid).firstOrNull;
    final yoneticiMi = oda?.tur == OdaTuru.grup &&
        (benimUyelik?.rol == OdaRolu.sahip ||
            benimUyelik?.rol == OdaRolu.yonetici);

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Oda Bilgisi', style: TextStyle(fontSize: 16)),
      ),
      govde: _yukleniyor
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CamKart(
                  cocuk: Column(
                    children: [
                      AvatarBileseni(ad: oda?.ad ?? 'Sohbet Odası', yaricap: 34),
                      const SizedBox(height: 12),
                      Text(
                        oda?.ad ?? 'Sohbet Odası',
                        style: TextStyle(
                          color: t.anaMetin,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if ((oda?.aciklama ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          oda!.aciklama,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          EtiketRozeti(
                            metin: '${oda?.seriSayaci ?? 0} Gün Seri',
                            renk: t.rozetVurgu,
                            ikon: LucideIcons.flame,
                          ),
                          EtiketRozeti(
                            metin:
                                'Seviye ${oda?.seviye ?? 1} • ${oda?.xpPuani ?? 0} XP',
                            renk: t.ikincilVurgu,
                            ikon: LucideIcons.award,
                          ),
                          for (final r in _rozetler)
                            EtiketRozeti(
                              metin: r.baslik,
                              renk: t.cevrimiciYesil,
                              ikon: LucideIcons.trophy,
                            ),
                        ],
                      ),
                      if (oda?.davetKodu case final davetKodu?
                          when davetKodu.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: davetKodu));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Davet kodu kopyalandı: $davetKodu',
                                ),
                              ),
                            );
                          },
                          icon: Icon(LucideIcons.copy, size: 15, color: t.anaVurgu),
                          label: Text(
                            'Davet Kodu: $davetKodu',
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CamKart(
                  cocuk: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Üyeler (${_uyeler.length})',
                            style: TextStyle(
                              color: t.anaMetin,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          if (yoneticiMi)
                            TextButton.icon(
                              onPressed: _uyeEkleModaliniAc,
                              icon: Icon(
                                LucideIcons.userPlus,
                                size: 15,
                                color: t.anaVurgu,
                              ),
                              label: Text(
                                'Üye Ekle',
                                style: TextStyle(
                                  color: t.anaVurgu,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final u in _uyeler)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: AvatarBileseni(ad: u.gorunenAd, yaricap: 19),
                          title: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  u.gorunenAd,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: t.anaMetin,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if ((u.etiketMetni ?? '').isNotEmpty) ...[
                                const SizedBox(width: 6),
                                EtiketRozeti(
                                  metin: u.etiketMetni!,
                                  renk: _hextenRenk(u.etiketRenkHex, t.anaVurgu),
                                ),
                              ],
                            ],
                          ),
                          subtitle: Text(
                            '@${u.kullaniciAdi} • ${_rolMetni(u.rol)}',
                            style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          trailing: IconButton(
                            icon: Icon(LucideIcons.tag, size: 17, color: t.anaVurgu),
                            tooltip: 'Kişi Etiketini Düzenle',
                            onPressed: () => _etiketDuzenle(u),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CamKart(
                  cocuk: Column(
                    children: [
                      if (yoneticiMi) ...[
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: t.anaVurgu,
                          title: Text(
                            'Duyuru Modu',
                            style: TextStyle(color: t.anaMetin, fontSize: 14),
                          ),
                          subtitle: Text(
                            'Yalnızca sahip ve yöneticiler mesaj gönderebilir',
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                          value: _duyuruModu,
                          onChanged: (v) async {
                            setState(() => _duyuruModu = v);
                            await ref
                                .read(odaDeposuProvider)
                                .odaAyarlariniGuncelle(
                                  odaId: widget.odaId,
                                  duyuruModuMu: v,
                                );
                          },
                        ),
                        Divider(color: t.inceKenarlik),
                      ],
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeTrackColor: t.anaVurgu,
                        title: Text(
                          'Oda Medya Görünürlüğü',
                          style: TextStyle(color: t.anaMetin, fontSize: 14),
                        ),
                        subtitle: Text(
                          'Açıkken bu odadaki medyalar telefon galerisine kaydedilir',
                          style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                        ),
                        value: _odaMedyaGorunurlugu,
                        onChanged: (v) async {
                          setState(() => _odaMedyaGorunurlugu = v);
                          await ref
                              .read(odaDeposuProvider)
                              .uyelikTercihleriniGuncelle(
                                odaId: widget.odaId,
                                medyaGorunurluguEzmesi: v,
                              );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  String _rolMetni(OdaRolu rol) => switch (rol) {
        OdaRolu.sahip => 'Sahip',
        OdaRolu.yonetici => 'Yönetici',
        OdaRolu.uye => 'Üye',
      };

  Color _hextenRenk(String? hex, Color yedek) {
    if (hex == null || hex.isEmpty) return yedek;
    final temiz = hex.replaceFirst('#', '');
    final deger = int.tryParse('FF$temiz', radix: 16);
    return deger != null ? Color(deger) : yedek;
  }
}
