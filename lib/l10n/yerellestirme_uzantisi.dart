import 'package:flutter/widgets.dart';
import 'package:sohbet_uygulamasi/l10n/app_localizations.dart';

/// Widget'larda yerelleştirilmiş metinlere kısa erişim (`context.metinler`).
extension YerellestirmeContextUzantisi on BuildContext {
  /// Aktif dildeki [UygulamaMetinleri] örneği.
  UygulamaMetinleri get metinler => UygulamaMetinleri.of(this)!;
}
