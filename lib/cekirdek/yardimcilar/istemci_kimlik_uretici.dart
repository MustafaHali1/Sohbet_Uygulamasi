import 'package:uuid/uuid.dart';

/// Offline-First idempotency için benzersiz istemci kimlikleri üretir.
///
/// Her gönderilen mesajda bir UUIDv4 `client_message_id` oluşturularak ağ
/// kopması durumunda sunucuda çift mesaj oluşması engellenir.
class IstemciKimlikUretici {
  /// [IstemciKimlikUretici] oluşturur.
  const IstemciKimlikUretici();

  static const Uuid _uuid = Uuid();

  /// Yeni bir rastgele UUIDv4 üretir.
  String yeniKimlikUret() => _uuid.v4();
}
