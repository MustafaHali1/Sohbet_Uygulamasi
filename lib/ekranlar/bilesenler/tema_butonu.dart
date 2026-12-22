import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hareket_sistemi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Tasarım sistemine %100 uyumlu birincil aksiyon butonu (`12px` radius,
/// `120ms` `motion_instant` `0.96` basma ölçeği).
class AnaButon extends StatefulWidget {
  /// [AnaButon] oluşturur.
  const AnaButon({
    required this.etiket,
    required this.tiklandiginda,
    this.ikon,
    this.yukleniyorMu = false,
    this.tamGenislik = true,
    super.key,
  });

  /// Buton üzerindeki metin.
  final String etiket;

  /// Tıklama geri çağrımı (`null` ise pasif görünür).
  final VoidCallback? tiklandiginda;

  /// Opsiyonel Lucide vektör ikonu.
  final IconData? ikon;

  /// İşlem sürerken yüklenme göstergesi gösterir.
  final bool yukleniyorMu;

  /// Yatayda tam genişlik kaplayıp kaplamayacağı.
  final bool tamGenislik;

  @override
  State<AnaButon> createState() => _AnaButonState();
}

class _AnaButonState extends State<AnaButon> {
  bool _basili = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final etkin = !widget.yukleniyorMu && widget.tiklandiginda != null;

    final icerik = widget.yukleniyorMu
        ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: t.vurguUstuMetin,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.ikon != null) ...[
                Icon(widget.ikon, size: 18, color: t.vurguUstuMetin),
                const SizedBox(width: 8),
              ],
              Text(
                widget.etiket,
                style: TextStyle(
                  color: t.vurguUstuMetin,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          );

    final buton = GestureDetector(
      onTapDown: etkin ? (_) => setState(() => _basili = true) : null,
      onTapUp: etkin ? (_) => setState(() => _basili = false) : null,
      onTapCancel: etkin ? () => setState(() => _basili = false) : null,
      child: AnimatedScale(
        scale: _basili ? 0.96 : 1.0,
        duration: DirectHareket.sure(context, DirectHareket.instant),
        curve: DirectHareket.instantCurve,
        child: FilledButton(
          onPressed: widget.yukleniyorMu ? null : widget.tiklandiginda,
          style: FilledButton.styleFrom(
            backgroundColor: _basili ? t.basilmisVurgu : t.anaVurgu,
            disabledBackgroundColor: t.anaVurgu.withValues(alpha: 0.45),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: icerik,
        ),
      ),
    );

    return widget.tamGenislik
        ? SizedBox(width: double.infinity, child: buton)
        : buton;
  }
}

/// Tasarım sistemine uyumlu 1px kenarlıklı metin giriş alanı (`12px` radius).
class TemaMetinAlani extends StatelessWidget {
  /// [TemaMetinAlani] oluşturur.
  const TemaMetinAlani({
    required this.denetleyici,
    required this.ipucu,
    this.solIkon,
    this.sagBilesen,
    this.gizliMetinMi = false,
    this.klavyeTipi,
    this.enCokSatir = 1,
    this.degistiginde,
    super.key,
  });

  /// Metin denetleyicisi.
  final TextEditingController denetleyici;

  /// Placeholder ipucu metni.
  final String ipucu;

  /// Sol taraftaki Lucide ikonu.
  final IconData? solIkon;

  /// Sağ taraftaki opsiyonel ikon/buton (ör. parola görünürlük tuşu).
  final Widget? sagBilesen;

  /// Parola alanı için gizleme bayrağı.
  final bool gizliMetinMi;

  /// Klavye giriş türü.
  final TextInputType? klavyeTipi;

  /// Maksimum satır sayısı.
  final int enCokSatir;

  /// Metin değiştikçe çalışan geri çağrım.
  final ValueChanged<String>? degistiginde;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final yaricap = enCokSatir > 1 ? 16.0 : 24.0;
    final kenar = OutlineInputBorder(
      borderRadius: BorderRadius.circular(yaricap),
      borderSide: BorderSide(color: t.inceKenarlik),
    );

    return TextField(
      controller: denetleyici,
      obscureText: gizliMetinMi,
      keyboardType: klavyeTipi,
      maxLines: gizliMetinMi ? 1 : enCokSatir,
      onChanged: degistiginde,
      style: TextStyle(color: t.anaMetin, fontSize: 15),
      decoration: InputDecoration(
        hintText: ipucu,
        hintStyle: TextStyle(color: t.ikincilMetin, fontSize: 14),
        filled: true,
        fillColor: t.yuzey,
        prefixIcon: solIkon != null
            ? Icon(solIkon, size: 18, color: t.ikincilMetin)
            : null,
        suffixIcon: sagBilesen,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: kenar,
        enabledBorder: kenar,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(yaricap),
          borderSide: BorderSide(color: t.anaVurgu, width: 1.5),
        ),
      ),
    );
  }
}
