import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Odadaki canlı Presence durumlarını, aktivite göstergesini ve 10 sn cooldown
/// korumalı Dürtme (Nudge) aksiyonunu gösteren üst şerit bileşeni.
class CanliDurumBari extends StatelessWidget {
  /// [CanliDurumBari] oluşturur.
  const CanliDurumBari({
    required this.aktifUyeler,
    required this.benimKimligim,
    required this.benimDurumum,
    required this.durumSecildi,
    required this.uyeDurtuldu,
    super.key,
  });

  /// Realtime Presence üzerinden gelen çevrimiçi üye haritaları.
  final List<Map<String, dynamic>> aktifUyeler;

  /// Giriş yapmış kullanıcının UUID kimliği.
  final String? benimKimligim;

  /// Kullanıcının seçtiği kısa süreli oda durumu.
  final String benimDurumum;

  /// Kullanıcı yeni bir kısa durum seçtiğinde çağrılır.
  final ValueChanged<String> durumSecildi;

  /// Bir üyeye Dürt (Ping/Nudge) gönderilmek istendiğinde çağrılır.
  final ValueChanged<String> uyeDurtuldu;

  static const _hazirDurumlar = ['Müsait', 'Çalışıyor', 'Molada', 'Meşgul'];

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final digerUyeler = aktifUyeler
        .where((u) => u['user_id'] != benimKimligim && u['user_id'] != null)
        .toList();

    final aktiviteMetni = _aktiviteOzeti(context, digerUyeler);

    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: t.yuzey.withValues(alpha: 0.92),
        border: Border(bottom: BorderSide(color: t.inceKenarlik)),
      ),
      child: Row(
        children: [
          // Kendi durumunu tek dokunuşla seçme rozeti
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => _durumSeciciAc(context, t),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: t.anaVurgu.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: t.anaVurgu.withValues(alpha: 0.35)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: t.cevrimiciYesil,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    context.canliDurumEtiketi(benimDurumum),
                    style: TextStyle(
                      color: t.anaMetin,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(LucideIcons.chevronDown, size: 12, color: t.ikincilMetin),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Canlı yazıyor/kaydediyor bilgisi veya çevrimiçi üyeler + Dürt
          Expanded(
            child: aktiviteMetni != null
                ? Row(
                    children: [
                      Icon(LucideIcons.activity, size: 13, color: t.anaVurgu),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          aktiviteMetni,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: t.anaVurgu,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  )
                : digerUyeler.isEmpty
                    ? Text(
                        context.metinler.noOtherOnlineMembers,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                      )
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: digerUyeler.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 6),
                        itemBuilder: (context, i) {
                          final u = digerUyeler[i];
                          final hedefId = u['user_id'] as String;
                          final durum = (u['status_text'] as String?) ??
                              context.metinler.onlineStatus;
                          return Center(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: () => uyeDurtuldu(hedefId),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: t.yukseltilmisYuzey,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(color: t.inceKenarlik),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      LucideIcons.bellRing,
                                      size: 12,
                                      color: t.rozetVurgu,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      context.metinler.nudgeWithStatus(
                                        context.canliDurumEtiketi(durum),
                                      ),
                                      style: TextStyle(
                                        color: t.anaMetin,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  String? _aktiviteOzeti(
    BuildContext context,
    List<Map<String, dynamic>> digerUyeler,
  ) {
    final m = context.metinler;
    for (final u in digerUyeler) {
      final a = u['activity'] as String?;
      if (a == 'typing') return m.memberTypingActivity;
      if (a == 'recording_voice') return m.memberRecordingVoiceActivity;
      if (a == 'recording_video') return m.memberRecordingVideoActivity;
      if (a == 'uploading_file') return m.memberUploadingFileActivity;
    }
    return null;
  }

  void _durumSeciciAc(BuildContext context, UygulamaRenkTokenlari t) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.metinler.selectLiveStatusTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final d in _hazirDurumlar)
                    ChoiceChip(
                      label: Text(context.canliDurumEtiketi(d)),
                      selected: benimDurumum == d,
                      selectedColor: t.anaVurgu,
                      backgroundColor: t.yukseltilmisYuzey,
                      labelStyle: TextStyle(
                        color: benimDurumum == d
                            ? t.vurguUstuMetin
                            : t.anaMetin,
                        fontSize: 13,
                      ),
                      onSelected: (_) {
                        durumSecildi(d);
                        Navigator.of(ctx).pop();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
