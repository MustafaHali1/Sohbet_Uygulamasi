import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/dairesel_video_oynatici.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/etkilesim_kartlari.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/medya_onizleme_ekrani.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/mesaj_efekt_bilesenleri.dart';
import 'package:sohbet_uygulamasi/ekranlar/oda/sesli_mesaj_bilesenleri.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hareket_sistemi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:video_player/video_player.dart';

/// Markdown, Kod Bloğu (kopyala butonuyla), Sesli Mesaj, Dairesel Video Notu,
/// Dosya, Çizim, Spoiler, Efekt ve Etkileşim Kartlarını tek çatı altında
/// çizen zengin sohbet balonu.
class ZenginMesajBalonu extends ConsumerStatefulWidget {
  /// [ZenginMesajBalonu] oluşturur.
  const ZenginMesajBalonu({
    required this.mesaj,
    required this.bendenMi,
    required this.uzunBasildi,
    this.gonderenAdi,
    this.gonderenAvatarUrl,
    this.gonderenEtiketi,
    this.gonderenEtiketRenkHex,
    this.altTartismaSayisi = 0,
    this.altTartismaAc,
    this.seciliMi = false,
    this.secimIptal,
    this.tepkiSecildi,
    this.tepkiler = const [],
    this.tikDurumu,
    this.yanitlananMesaj,
    this.yanitlananGonderenAdi,
    this.yanitla,
    this.yanitlananaGit,
    this.vurguluMu = false,
    super.key,
  });

  final MesajModeli mesaj;
  final bool bendenMi;
  final VoidCallback uzunBasildi;
  final String? gonderenAdi;
  final String? gonderenAvatarUrl;
  final String? gonderenEtiketi;
  final String? gonderenEtiketRenkHex;
  final int altTartismaSayisi;
  final VoidCallback? altTartismaAc;
  final bool seciliMi;
  final VoidCallback? secimIptal;
  final ValueChanged<String>? tepkiSecildi;
  final List<String> tepkiler;
  final MesajTikDurumu? tikDurumu;
  final MesajModeli? yanitlananMesaj;
  final String? yanitlananGonderenAdi;
  final VoidCallback? yanitla;
  final VoidCallback? yanitlananaGit;
  final bool vurguluMu;

  @override
  ConsumerState<ZenginMesajBalonu> createState() => _ZenginMesajBalonuState();
}

class _ZenginMesajBalonuState extends ConsumerState<ZenginMesajBalonu> {
  static final Set<String> _acilanTekSeferlikler = {};
  bool _spoilerAcik = false;
  bool _dosyaAciliyor = false;
  double? _indirmeYuzdesi;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final m = widget.mesaj;

    // Sistem mesajları (ör. "Ahmet gruptan ayrıldı") ortalanmış bilgi hapı olur
    if (m.tur == MesajTuru.sistem) {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: t.yuzey.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: t.inceKenarlik),
          ),
          child: Text(
            m.icerik ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(color: t.ikincilMetin, fontSize: 11),
          ),
        ),
      );
    }

    final balonRengi = widget.bendenMi ? t.gidenBalon : t.gelenBalon;
    final metinRengi = widget.bendenMi ? t.gidenBalonMetin : t.anaMetin;
    final cercevesizVideoMu =
        m.tur == MesajTuru.goruntuluMesaj && m.silinmeZamani == null;
    final seffafCizimMi = m.tur == MesajTuru.cizim &&
        m.silinmeZamani == null &&
        (m.ustveri['transparent_doodle'] as bool? ?? false);
    final tekSeferlikMedyaMi =
        m.tur == MesajTuru.medya && (m.ustveri['view_once'] as bool? ?? false);
    final darMedyaMi = m.silinmeZamani == null &&
        ((m.tur == MesajTuru.medya && !tekSeferlikMedyaMi) ||
            m.tur == MesajTuru.cizim);
    final saatGorselUstundeMi = m.silinmeZamani == null &&
        ((m.tur == MesajTuru.medya &&
                !tekSeferlikMedyaMi &&
                !_medyaAltyaziVarMi(context, m)) ||
            m.tur == MesajTuru.cizim);
    final gonderenGoster =
        !widget.bendenMi && (widget.gonderenAdi?.isNotEmpty ?? false);

    const hizliTepkiler = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

    final icerik = GestureDetector(
      onTap: widget.seciliMi ? widget.secimIptal : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 2),
        decoration: (widget.seciliMi || widget.vurguluMu)
            ? BoxDecoration(
                color: t.anaVurgu.withValues(alpha: widget.vurguluMu ? 0.24 : 0.16),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Column(
          crossAxisAlignment:
              widget.bendenMi ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (widget.seciliMi && widget.tepkiSecildi != null)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: t.yuzey,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: t.inceKenarlik),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.28),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final emoji in hizliTepkiler)
                      InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          HapticFeedback.selectionClick();
                          widget.tepkiSecildi!(emoji);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          child: Text(
                            emoji,
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                      ),
                    const SizedBox(width: 2),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => _tumEmojilerSeciciAc(context, t),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: t.yukseltilmisYuzey,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          LucideIcons.plus,
                          size: 16,
                          color: t.anaMetin,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Align(
              alignment:
                  widget.bendenMi ? Alignment.centerRight : Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (gonderenGoster) ...[
                    Padding(
                      padding: const EdgeInsets.only(right: 6, bottom: 8),
                      child: AvatarBileseni(
                        ad: widget.gonderenAdi!,
                        fotoUrl: widget.gonderenAvatarUrl,
                        yaricap: 14,
                      ),
                    ),
                  ],
                  GestureDetector(
                    onLongPress: widget.uzunBasildi,
                    child: Container(
                      margin: EdgeInsets.only(
                        bottom: widget.tepkiler.isEmpty &&
                                widget.altTartismaSayisi == 0
                            ? 8
                            : 3,
                      ),
                      padding: (cercevesizVideoMu || seffafCizimMi || darMedyaMi)
                          ? const EdgeInsets.all(4)
                          : const EdgeInsets.fromLTRB(9, 6, 9, 5),
                      constraints: const BoxConstraints(maxWidth: 280),
                      decoration: (cercevesizVideoMu || seffafCizimMi)
                          ? null
                          : BoxDecoration(
                              color: balonRengi,
                              borderRadius: BorderRadiusDirectional.only(
                                topStart: const Radius.circular(18),
                                topEnd: const Radius.circular(18),
                                bottomStart:
                                    Radius.circular(widget.bendenMi ? 18 : 4),
                                bottomEnd:
                                    Radius.circular(widget.bendenMi ? 4 : 18),
                              ),
                              border: widget.bendenMi
                                  ? null
                                  : Border.all(
                                      color:
                                          t.inceKenarlik.withValues(alpha: 0.6),
                                    ),
                            ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (gonderenGoster &&
                              !cercevesizVideoMu &&
                              !seffafCizimMi)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      widget.gonderenAdi!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: _gonderenRengi(m.gonderenId),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  if ((widget.gonderenEtiketi ?? '')
                                      .isNotEmpty) ...[
                                    const SizedBox(width: 6),
                                    EtiketRozeti(
                                      metin: widget.gonderenEtiketi!,
                                      renk: _hexRenk(
                                        widget.gonderenEtiketRenkHex,
                                        t.ikincilVurgu,
                                      ),
                                      kucukMu: true,
                                    ),
                                  ],
                                ],
                              ),
                            ),
              if (m.yanitlananId != null && m.silinmeZamani == null)
                _yanitAlintiKutusu(context, t, metinRengi),
              if ((m.efekt != MesajEfekti.yok &&
                      m.efekt != MesajEfekti.hediye) ||
                  m.sabitliMi ||
                  m.sessizMi)
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (m.sabitliMi)
                        _kucukRozet(LucideIcons.pin, context.metinler.pinnedBadge, metinRengi),
                      if (m.sessizMi)
                        _kucukRozet(LucideIcons.bellOff, context.metinler.silentLabel, metinRengi),
                      if (m.efekt != MesajEfekti.yok)
                        _kucukRozet(
                          LucideIcons.sparkles,
                          _efektAdi(context, m.efekt),
                          metinRengi,
                        ),
                    ],
                  ),
                ),
              Builder(
                builder: (context) {
                  final icerikMetni = m.icerik ?? '';
                  final satirIciSaatMi = m.tur == MesajTuru.metin &&
                      m.silinmeZamani == null &&
                      m.efekt == MesajEfekti.yok &&
                      !m.spoilerMi &&
                      !saatGorselUstundeMi &&
                      icerikMetni.length <= 28 &&
                      !icerikMetni.contains('\n') &&
                      !icerikMetni.contains('```');
                  final saatSatiri = Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (m.duzenlenmeZamani != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: Text(
                            context.metinler.editedLabel,
                            style: TextStyle(
                              color: metinRengi.withValues(alpha: 0.65),
                              fontSize: 9,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      Text(
                        TarihBicimleyici.saatDakika(m.olusturulmaZamani),
                        style: DirectTipografi.mono(
                          renk: metinRengi.withValues(alpha: 0.72),
                          boyut: 10,
                        ),
                      ),
                      if (widget.bendenMi) ...[
                        const SizedBox(width: 4),
                        _tikIkonu(t, m, metinRengi),
                      ],
                    ],
                  );
                  if (satirIciSaatMi) {
                    return Wrap(
                      alignment: WrapAlignment.end,
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: 8,
                      runSpacing: 2,
                      children: [
                        _icerikOlustur(context, t, metinRengi),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 1),
                          child: saatSatiri,
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        children: [
                          MesajEfektSarici(
                            efekt: m.efekt,
                            metinRengi: metinRengi,
                            cocuk: _icerikOlustur(context, t, metinRengi),
                          ),
                          if (saatGorselUstundeMi)
                            Positioned(
                              right: 6,
                              bottom: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.52),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      TarihBicimleyici.saatDakika(
                                        m.olusturulmaZamani,
                                      ),
                                      style: DirectTipografi.mono(
                                        renk: Colors.white,
                                        boyut: 10,
                                      ),
                                    ),
                                    if (widget.bendenMi) ...[
                                      const SizedBox(width: 4),
                                      _tikIkonu(t, m, Colors.white),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (!saatGorselUstundeMi) ...[
                        const SizedBox(height: 2),
                        saatSatiri,
                      ],
                    ],
                  );
                },
              ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.altTartismaSayisi > 0 && widget.altTartismaAc != null)
              Padding(
                padding: EdgeInsets.only(
                  bottom: widget.tepkiler.isEmpty ? 8 : 4,
                  left: gonderenGoster ? 34 : 4,
                  right: 4,
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: widget.altTartismaAc,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: t.anaVurgu.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border:
                          Border.all(color: t.anaVurgu.withValues(alpha: 0.32)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.messageSquareReply,
                          size: 13,
                          color: t.anaVurgu,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          context.metinler.threadRepliesLink(widget.altTartismaSayisi),
                          style: TextStyle(
                            color: t.anaVurgu,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (widget.tepkiler.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 6, right: 6),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: t.yuzey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.inceKenarlik),
                  ),
                  child: Text(
                    widget.tepkiler.join(' '),
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    final animasyonluIcerik = TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: DirectHareket.sure(context, DirectHareket.fast),
      curve: DirectHareket.fastCurve,
      builder: (context, tVal, child) {
        if (DirectHareket.hareketAzaltildiMi(context)) {
          return Opacity(opacity: tVal, child: child);
        }
        return Opacity(
          opacity: tVal,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - tVal)),
            child: Transform.scale(
              scale: 0.95 + (0.05 * tVal),
              alignment: widget.bendenMi
                  ? AlignmentDirectional.bottomEnd
                  : AlignmentDirectional.bottomStart,
              child: child,
            ),
          ),
        );
      },
      child: icerik,
    );

    if (widget.yanitla == null || m.silinmeZamani != null) {
      return animasyonluIcerik;
    }

    return Dismissible(
      key: ValueKey('yanit_kaydir_${m.istemciMesajId}'),
      direction: DismissDirection.startToEnd,
      dismissThresholds: const {DismissDirection.startToEnd: 0.16},
      confirmDismiss: (_) async {
        await HapticFeedback.lightImpact();
        widget.yanitla?.call();
        return false;
      },
      background: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: t.yuzey.withValues(alpha: 0.9),
              shape: BoxShape.circle,
              border: Border.all(color: t.inceKenarlik),
            ),
            child: Icon(LucideIcons.reply, size: 18, color: t.anaVurgu),
          ),
        ),
      ),
      child: animasyonluIcerik,
    );
  }

  Widget _yanitAlintiKutusu(
    BuildContext context,
    UygulamaRenkTokenlari t,
    Color metinRengi,
  ) {
    final hedef = widget.yanitlananMesaj;
    final metinler = context.metinler;
    final gonderen = widget.yanitlananGonderenAdi;
    final ozet = hedef == null
        ? metinler.replyingFallback
        : (hedef.silinmeZamani != null
            ? metinler.deletedMessageText
            : _yanitOzetMetni(context, hedef));
    final vurgu = widget.bendenMi
        ? Colors.white.withValues(alpha: 0.8)
        : t.anaVurgu;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Material(
          color: widget.bendenMi
              ? Colors.black.withValues(alpha: 0.14)
              : t.yukseltilmisYuzey.withValues(alpha: 0.8),
          child: InkWell(
            onTap: widget.yanitlananaGit,
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 1.5, color: vurgu),
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (gonderen != null && gonderen.isNotEmpty)
                            Text(
                              gonderen,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: vurgu,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          Text(
                            ozet,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: metinRengi.withValues(alpha: 0.8),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w400,
                              fontStyle: hedef?.silinmeZamani != null
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _yanitOzetMetni(BuildContext context, MesajModeli hedef) {
    return mesajYanitOzetMetni(context, hedef);
  }

  Widget _icerikOlustur(
    BuildContext context,
    UygulamaRenkTokenlari t,
    Color metinRengi,
  ) {
    final m = widget.mesaj;
    if (m.silinmeZamani != null) {
      return Text(
        context.metinler.deletedMessageText,
        style: TextStyle(
          color: metinRengi.withValues(alpha: 0.7),
          fontSize: 13,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    switch (m.tur) {
      case MesajTuru.sesliMesaj:
        return SesliMesajBalonu(
          mesajId: m.istemciMesajId,
          ustveri: m.ustveri,
          metinRengi: metinRengi,
          odaId: m.odaId,
        );
      case MesajTuru.goruntuluMesaj:
        return DaireselVideoOynatici(
          ustveri: m.ustveri,
          metinRengi: metinRengi,
          odaId: m.odaId,
        );
      case MesajTuru.dosya:
        return _dosyaKartiWidget(metinRengi);
      case MesajTuru.cizim:
        return _cizimWidget(metinRengi);
      case MesajTuru.anket:
        return AnketMesajKarti(mesaj: m, metinRengi: metinRengi);
      case MesajTuru.etkinlik:
        return EtkinlikMesajKarti(mesaj: m, metinRengi: metinRengi);
      case MesajTuru.medya:
        return _medyaWidget(metinRengi);
      case MesajTuru.metin:
      case MesajTuru.sistem:
        return _metinVeKodWidget(context, t, metinRengi);
    }
  }

  Widget _metinVeKodWidget(
    BuildContext context,
    UygulamaRenkTokenlari t,
    Color metinRengi,
  ) {
    final icerik = widget.mesaj.icerik ?? '';
    final kodBlokuEslesme = RegExp(r'```(\w*)\n([\s\S]*?)```').firstMatch(icerik);

    Widget govde;
    if (kodBlokuEslesme != null) {
      final dil = kodBlokuEslesme.group(1)?.isNotEmpty == true
          ? kodBlokuEslesme.group(1)!
          : 'kod';
      final kod = (kodBlokuEslesme.group(2) ?? '').trimRight();
      govde = Container(
        width: 265,
        decoration: BoxDecoration(
          color: t.arkaPlan.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: t.inceKenarlik),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: t.yukseltilmisYuzey,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(9)),
              ),
              child: Row(
                children: [
                  Icon(LucideIcons.code2, size: 13, color: t.anaVurgu),
                  const SizedBox(width: 6),
                  Text(
                    dil.toUpperCase(),
                    style: TextStyle(
                      color: t.ikincilMetin,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: kod));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(context.metinler.codeCopied)),
                      );
                    },
                    child: Row(
                      children: [
                        Icon(LucideIcons.copy, size: 12, color: t.anaVurgu),
                        const SizedBox(width: 4),
                        Text(
                          'Kopyala',
                          style: TextStyle(color: t.anaVurgu, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(10),
              child: Text(
                kod,
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: t.anaMetin,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      );
    } else if (icerik.contains('**') ||
        icerik.contains('`') ||
        icerik.contains('_')) {
      govde = MarkdownBody(
        data: icerik,
        styleSheet: MarkdownStyleSheet(
          p: TextStyle(color: metinRengi, fontSize: 14),
          code: TextStyle(
            fontFamily: 'monospace',
            color: metinRengi,
            backgroundColor: metinRengi.withValues(alpha: 0.14),
            fontSize: 12,
          ),
        ),
      );
    } else {
      govde = Text(
        icerik,
        style: TextStyle(color: metinRengi, fontSize: 14),
      );
    }

    if (widget.mesaj.spoilerMi && !_spoilerAcik) {
      return _PariltiliSpoiler(
        parcacikRengi: metinRengi,
        acildi: () => setState(() => _spoilerAcik = true),
        cocuk: govde,
      );
    }
    return govde;
  }

  Future<void> _tumEmojilerSeciciAc(
    BuildContext context,
    UygulamaRenkTokenlari t,
  ) async {
    final ctrl = TextEditingController();
    const ekstraEmojiler = [
      '🔥', '🎉', '👏', '💯', '🤩', '😎', '🤔', '😡',
      '🤯', '🥳', '🫶', '🤝', '💪', '👀', '💀', '✨',
      '⚽', '🏆', '🎵', '📌', '✅', '❌', '🚀', '💎',
    ];
    final secilen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.metinler.pickAnyEmojiTitle,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ctrl,
              autofocus: true,
              style: const TextStyle(fontSize: 22),
              decoration: InputDecoration(
                hintText: context.metinler.pickAnyEmojiHint,
                hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 13),
                filled: true,
                fillColor: t.yukseltilmisYuzey,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) {
                final temiz = v.trim();
                if (temiz.isNotEmpty) {
                  Navigator.of(ctx).pop(temiz.characters.first);
                }
              },
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final e in ekstraEmojiler)
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => Navigator.of(ctx).pop(e),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(e, style: const TextStyle(fontSize: 24)),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
    if (secilen != null && secilen.isNotEmpty) {
      widget.tepkiSecildi?.call(secilen);
    }
  }

  Future<void> _dosyayiAc() async {
    if (_dosyaAciliyor) return;
    final depolamaYolu = widget.mesaj.ustveri['storage_path'] as String?;
    if (depolamaYolu == null || depolamaYolu.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.metinler.fileLinkNotFound)),
      );
      return;
    }

    final dosyaAdi = (widget.mesaj.ustveri['file_name'] as String?) ??
        widget.mesaj.icerik ??
        'dosya';
    final depolamaKovasi =
        (widget.mesaj.ustveri['storage_bucket'] as String?) ?? 'chat-media';

    setState(() {
      _dosyaAciliyor = true;
      _indirmeYuzdesi = 0.0;
    });
    try {
      final sonuc = await ref
          .read(dosyaIndirmeVeAcmaProvider)
          .indirVeYereldeAc(
            odaId: widget.mesaj.odaId,
            depolamaKovasi: depolamaKovasi,
            depolamaYolu: depolamaYolu,
            dosyaAdi: dosyaAdi,
            ilerlemeBildir: (y) {
              if (mounted) setState(() => _indirmeYuzdesi = y);
            },
          );
      if (!mounted) return;
      if (sonuc case Basarisiz<String>(:final hata)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(hata.kullaniciMesaji)),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _dosyaAciliyor = false;
          _indirmeYuzdesi = null;
        });
      }
    }
  }

  Widget _dosyaKartiWidget(Color metinRengi) {
    final ad = (widget.mesaj.ustveri['file_name'] as String?) ??
        widget.mesaj.icerik ??
        context.metinler.fileLabel;
    final boyut = (widget.mesaj.ustveri['file_size'] as num?)?.toInt() ?? 0;
    final mb = (boyut / (1024 * 1024)).toStringAsFixed(2);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: _dosyayiAc,
      child: SizedBox(
        width: 240,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: metinRengi.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: _dosyaAciliyor
                  ? Padding(
                      padding: const EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        value: (_indirmeYuzdesi ?? 0) > 0
                            ? _indirmeYuzdesi
                            : null,
                        strokeWidth: 2,
                        color: metinRengi,
                      ),
                    )
                  : Icon(LucideIcons.fileDown, size: 18, color: metinRengi),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ad,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: metinRengi,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _dosyaAciliyor
                        ? context.metinler.downloadingPercent(
                            ((_indirmeYuzdesi ?? 0) * 100).round(),
                          )
                        : (boyut > 0
                            ? '$mb MB • ${context.metinler.tapToOpenFile}'
                            : context.metinler.tapToOpenFile),
                    style: TextStyle(
                      color: metinRengi.withValues(alpha: 0.78),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _medyaAltyaziVarMi(BuildContext context, MesajModeli m) {
    final metinler = context.metinler;
    final altyazi = (m.icerik ?? '').trim();
    return altyazi.isNotEmpty &&
        altyazi != metinler.photoLabel &&
        altyazi != metinler.videoLabel &&
        altyazi != 'Fotoğraf' &&
        altyazi != 'Video';
  }

  Widget _medyaWidget(Color metinRengi) {
    final m = context.metinler;
    final ust = widget.mesaj.ustveri;
    final videoMu = (ust['media_kind'] as String?) == 'video';
    final tekSeferlik = (ust['view_once'] as bool?) ?? false;
    final acildiMi = _acilanTekSeferlikler.contains(widget.mesaj.istemciMesajId);
    final yerel = ust['local_path'] as String?;
    final depolamaYolu = ust['storage_path'] as String?;
    final kova = (ust['storage_bucket'] as String?) ?? 'chat-media';
    final ad = (ust['file_name'] as String?) ??
        (videoMu ? m.videoLabel : m.photoLabel);
    final sureSn = (ust['duration_sec'] as num?)?.toInt() ?? 0;
    final altyazi = (widget.mesaj.icerik ?? '').trim();
    final altyaziGoster = _medyaAltyaziVarMi(context, widget.mesaj);

    Future<void> tamEkranAc() async {
      if (tekSeferlik && acildiMi) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MedyaOnizlemeEkrani(
            baslik: ad,
            tekSeferlikMi: tekSeferlik,
            videoMu: videoMu,
            yerelYol: yerel,
            odaId: widget.mesaj.odaId,
            depolamaYolu: depolamaYolu,
            depolamaKovasi: kova,
          ),
        ),
      );
      if (tekSeferlik && mounted) {
        setState(() => _acilanTekSeferlikler.add(widget.mesaj.istemciMesajId));
      }
    }

    if (tekSeferlik) {
      return InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: acildiMi ? null : tamEkranAc,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: metinRengi.withValues(alpha: acildiMi ? 0.08 : 0.16),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: metinRengi.withValues(alpha: acildiMi ? 0.5 : 0.9),
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  acildiMi ? '✓' : '1',
                  style: TextStyle(
                    color: metinRengi.withValues(alpha: acildiMi ? 0.6 : 1),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                acildiMi
                    ? m.viewOnceOpenedLabel
                    : (videoMu ? m.videoLabel : m.photoLabel),
                style: TextStyle(
                  color: metinRengi.withValues(alpha: acildiMi ? 0.65 : 1),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontStyle: acildiMi ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (videoMu) {
      final videoKart = _VideoBalonKarti(
        yerelYol: yerel,
        odaId: widget.mesaj.odaId,
        depolamaYolu: depolamaYolu,
        depolamaKovasi: kova,
        sureSaniye: sureSn,
        acildiginda: tamEkranAc,
      );
      if (!altyaziGoster) return videoKart;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          videoKart,
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 2),
            child: Text(
              altyazi,
              style: TextStyle(color: metinRengi, fontSize: 13.5),
            ),
          ),
        ],
      );
    }

    Widget gorsel;
    if (yerel != null && File(yerel).existsSync()) {
      gorsel = GestureDetector(
        onTap: tamEkranAc,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            File(yerel),
            width: 240,
            height: 240,
            fit: BoxFit.cover,
          ),
        ),
      );
    } else if (depolamaYolu != null && depolamaYolu.isNotEmpty) {
      gorsel = FutureBuilder<Sonuc<String>>(
        future: ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.mesaj.odaId,
              depolamaYolu: depolamaYolu,
              depolamaKovasi: kova,
            ),
        builder: (context, anlik) {
          final sonuc = anlik.data;
          if (sonuc case Basarili<String>(:final veri)) {
            return GestureDetector(
              onTap: tamEkranAc,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: veri,
                  width: 240,
                  height: 240,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => SizedBox(
                    width: 240,
                    height: 170,
                    child: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: metinRengi,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
          return SizedBox(
            width: 240,
            height: 140,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: metinRengi,
              ),
            ),
          );
        },
      );
    } else {
      return _metinVeKodWidget(context, context.tokenlar, metinRengi);
    }

    if (!altyaziGoster) return gorsel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gorsel,
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 2),
          child: Text(
            altyazi,
            style: TextStyle(color: metinRengi, fontSize: 13.5),
          ),
        ),
      ],
    );
  }

  Widget _cizimWidget(Color metinRengi) {
    final yerel = widget.mesaj.ustveri['local_path'] as String?;
    final depolamaYolu = widget.mesaj.ustveri['storage_path'] as String?;
    final kova =
        (widget.mesaj.ustveri['storage_bucket'] as String?) ?? 'chat-media';

    if (yerel != null && File(yerel).existsSync()) {
      return GestureDetector(
        onTap: () => _cizimTamEkranAc(Image.file(File(yerel))),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            File(yerel),
            width: 225,
            height: 225,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    if (depolamaYolu != null && depolamaYolu.isNotEmpty) {
      return FutureBuilder<Sonuc<String>>(
        future: ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.mesaj.odaId,
              depolamaYolu: depolamaYolu,
              depolamaKovasi: kova,
            ),
        builder: (context, anlik) {
          final sonuc = anlik.data;
          if (sonuc case Basarili<String>(:final veri)) {
            return GestureDetector(
              onTap: () => _cizimTamEkranAc(
                CachedNetworkImage(imageUrl: veri, fit: BoxFit.contain),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: veri,
                  width: 225,
                  height: 225,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => SizedBox(
                    width: 225,
                    height: 160,
                    child: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: metinRengi,
                      ),
                    ),
                  ),
                  errorWidget: (_, __, ___) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.penTool, size: 16, color: metinRengi),
                      const SizedBox(width: 6),
                      Text(
                        context.metinler.drawingFailed,
                        style: TextStyle(color: metinRengi, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return SizedBox(
            width: 225,
            height: 160,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: metinRengi,
              ),
            ),
          );
        },
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(LucideIcons.penTool, size: 16, color: metinRengi),
        const SizedBox(width: 6),
        Text(context.metinler.drawingShared, style: TextStyle(color: metinRengi, fontSize: 13)),
      ],
    );
  }

  void _cizimTamEkranAc(Widget resim) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (ctx) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            title: Text(context.metinler.drawingTitle, style: const TextStyle(fontSize: 16)),
          ),
          body: Center(child: InteractiveViewer(child: resim)),
        ),
      ),
    );
  }

  Widget _tikIkonu(
    UygulamaRenkTokenlari t,
    MesajModeli m,
    Color metinRengi,
  ) {
    final durum = widget.tikDurumu ??
        switch (m.senkronDurumu) {
          SenkronDurumu.hatali => MesajTikDurumu.hatali,
          SenkronDurumu.senkronize => MesajTikDurumu.gonderildi,
          _ => MesajTikDurumu.bekliyor,
        };

    final pasifRenk = metinRengi.withValues(alpha: 0.72);
    return switch (durum) {
      MesajTikDurumu.hatali =>
        Icon(LucideIcons.circleAlert, size: 12, color: t.hataKirmizi),
      MesajTikDurumu.bekliyor =>
        Icon(LucideIcons.clock, size: 12, color: pasifRenk),
      MesajTikDurumu.gonderildi =>
        Icon(LucideIcons.check, size: 13, color: pasifRenk),
      MesajTikDurumu.iletildi =>
        Icon(LucideIcons.checkCheck, size: 13, color: pasifRenk),
      MesajTikDurumu.okundu =>
        Icon(LucideIcons.checkCheck, size: 13, color: t.okunduMavi),
    };
  }

  Widget _kucukRozet(IconData ikon, String metin, Color renk) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 11, color: renk.withValues(alpha: 0.8)),
          const SizedBox(width: 3),
          Text(
            metin,
            style: TextStyle(
              color: renk.withValues(alpha: 0.8),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color _gonderenRengi(String uid) {
    const palet = [
      Color(0xFF38BDF8),
      Color(0xFF34D399),
      Color(0xFFFBBF24),
      Color(0xFFF472B6),
      Color(0xFFA78BFA),
      Color(0xFFFB923C),
    ];
    return palet[uid.hashCode.abs() % palet.length];
  }

  Color _hexRenk(String? hex, Color yedek) {
    if (hex == null || hex.isEmpty) return yedek;
    final temiz = hex.replaceFirst('#', '');
    final deger = int.tryParse('FF$temiz', radix: 16);
    return deger != null ? Color(deger) : yedek;
  }

  String _efektAdi(BuildContext context, MesajEfekti e) {
    final m = context.metinler;
    return switch (e) {
      MesajEfekti.konfeti => m.effectConfetti,
      MesajEfekti.hediye => m.effectGift,
      MesajEfekti.fisilti => m.effectWhisper,
      MesajEfekti.vurgu => m.effectEmphasis,
      MesajEfekti.yok => '',
    };
  }
}

/// Telegram tarzı etiket metinsiz, titreşen parıltılı parçacık tozlu spoiler.
class _PariltiliSpoiler extends StatefulWidget {
  const _PariltiliSpoiler({
    required this.parcacikRengi,
    required this.acildi,
    required this.cocuk,
  });

  final Color parcacikRengi;
  final VoidCallback acildi;
  final Widget cocuk;

  @override
  State<_PariltiliSpoiler> createState() => _PariltiliSpoilerState();
}

class _PariltiliSpoilerState extends State<_PariltiliSpoiler>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        widget.acildi();
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Opacity(opacity: 0.25, child: widget.cocuk),
            ),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _anim,
                builder: (_, _) => CustomPaint(
                  painter: _SpoilerTozCizici(_anim.value, widget.parcacikRengi),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bir mesajın yanıt alıntısı / yanıt şeridinde gösterilecek kısa özet metnini üretir.
String mesajYanitOzetMetni(BuildContext context, MesajModeli hedef) {
  final metin = hedef.icerik?.trim() ?? '';
  if (metin.isNotEmpty) return metin;
  final metinler = context.metinler;
  return switch (hedef.tur) {
    MesajTuru.sesliMesaj => metinler.voiceMessageLabel,
    MesajTuru.goruntuluMesaj => metinler.videoNoteLabel,
    MesajTuru.cizim => metinler.drawingTitle,
    MesajTuru.anket => metinler.pollTitle,
    MesajTuru.etkinlik => metinler.eventTitle,
    MesajTuru.dosya =>
      (hedef.ustveri['file_name'] as String?) ?? metinler.fileLabel,
    MesajTuru.medya => (hedef.ustveri['is_video'] as bool? ?? false)
        ? metinler.videoLabel
        : metinler.photoLabel,
    _ => metinler.replyingFallback,
  };
}

class _SpoilerTozCizici extends CustomPainter {
  const _SpoilerTozCizici(this.faz, this.renk);

  final double faz;
  final Color renk;

  @override
  void paint(Canvas canvas, Size size) {
    final alan = size.width * size.height;
    final adet = (alan / 38).clamp(18, 120).toInt();

    for (var i = 0; i < adet; i++) {
      final rx = ((i * 73.13 + 17.7) % 100) / 100.0;
      final ry = ((i * 41.37 + 29.3) % 100) / 100.0;
      final parilti =
          (math.sin((faz * math.pi * 2) + (i * 0.9)) + 1.0) * 0.5;
      final x = (rx * size.width) + math.cos((faz * math.pi * 2) + i) * 1.4;
      final y = (ry * size.height) + math.sin((faz * math.pi * 2) + i) * 1.4;
      final boya = Paint()
        ..color = renk.withValues(alpha: 0.28 + parilti * 0.65);
      canvas.drawCircle(Offset(x, y), 1.15 + (i % 2) * 0.55, boya);
    }
  }

  @override
  bool shouldRepaint(covariant _SpoilerTozCizici oldDelegate) =>
      oldDelegate.faz != faz;
}

class _VideoBalonKarti extends ConsumerStatefulWidget {
  const _VideoBalonKarti({
    required this.yerelYol,
    required this.odaId,
    required this.depolamaYolu,
    required this.depolamaKovasi,
    required this.sureSaniye,
    required this.acildiginda,
  });

  final String? yerelYol;
  final String odaId;
  final String? depolamaYolu;
  final String depolamaKovasi;
  final int sureSaniye;
  final VoidCallback acildiginda;

  @override
  ConsumerState<_VideoBalonKarti> createState() => _VideoBalonKartiState();
}

class _VideoBalonKartiState extends ConsumerState<_VideoBalonKarti> {
  VideoPlayerController? _ctrl;
  int _sure = 0;

  @override
  void initState() {
    super.initState();
    _sure = widget.sureSaniye;
    Future.microtask(_kapakYukle);
  }

  Future<void> _kapakYukle() async {
    try {
      VideoPlayerController? c;
      if (widget.yerelYol != null && File(widget.yerelYol!).existsSync()) {
        c = VideoPlayerController.file(File(widget.yerelYol!));
      } else if (widget.depolamaYolu != null &&
          widget.depolamaYolu!.isNotEmpty) {
        final sonuc = await ref.read(r2DosyaServisiProvider).indirmeUrlUret(
              odaId: widget.odaId,
              depolamaYolu: widget.depolamaYolu!,
              depolamaKovasi: widget.depolamaKovasi,
            );
        if (sonuc case Basarili<String>(:final veri)) {
          c = VideoPlayerController.networkUrl(Uri.parse(veri));
        }
      }
      if (c == null) return;
      await c.initialize();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() {
        _ctrl = c;
        if (_sure <= 0) _sure = c!.value.duration.inSeconds;
      });
    } on Object {
      // Kapak yüklenemezse temiz koyu kart gösterilir.
    }
  }

  @override
  void dispose() {
    _ctrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _ctrl;
    final dk = (_sure ~/ 60).toString();
    final sn = (_sure % 60).toString().padLeft(2, '0');

    return GestureDetector(
      onTap: widget.acildiginda,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 240,
          height: 185,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (c != null && c.value.isInitialized)
                FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: c.value.size.width,
                    height: c.value.size.height,
                    child: VideoPlayer(c),
                  ),
                )
              else
                const ColoredBox(color: Colors.black54),
              Center(
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.play,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
              Positioned(
                left: 6,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.52),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        LucideIcons.video,
                        color: Colors.white,
                        size: 11,
                      ),
                      if (_sure > 0) ...[
                        const SizedBox(width: 4),
                        Text(
                          '$dk:$sn',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
