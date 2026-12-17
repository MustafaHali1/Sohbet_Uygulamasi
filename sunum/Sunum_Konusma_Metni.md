# Sohbet Uygulaması — Hoca Sunumu Konuşma Metni (Slayt Slayt)

Bu metin, [Sohbet_Uygulamasi_Sunum.pptx](file:///c:/Yeni_Android_Project/Sohbet_Uygulamasi/sunum/Sohbet_Uygulamasi_Sunum.pptx) dosyasındaki 12 slaytı sunarken ne söyleyeceğin için hazırlanmış kısa ve net konuşma rehberidir.

---

### Slayt 1 — Kapak
> "Merhaba hocam, bugün Flutter ve bulut veritabanı mimarisiyle geliştirdiğim **Sohbet Uygulaması** projesini sunacağım. Proje; yalnızca kayıtlı kullanıcıların erişebildiği, çok kullanıcılı, gerçek zamanlı mesajlaşma ve 500 MB'a kadar dosya paylaşımı sunan modern bir mobil uygulama."

### Slayt 2 — Hocanın Temel İstekleri ve Karşılıkları *(EN ÖNEMLİ SLAYT)*
> "Başlamadan önce projenin temel 4 gereksinimini nasıl karşıladığımı özetlemek istiyorum:
> 1. **Bir sohbet dosyası içinde birden çok kişinin paylaşımı:** Her grup bir sohbet odası olarak çalışıyor; üyeler mesaj, sesli/görüntülü not, anket, kontrol listesi, etkinlik, çizim ve serbest `#etiketli` dosyaları aynı alanda paylaşıyor. Ayrıca birebir DM ve Kayıtlı Mesajlarım alanı da var.
> 2. **Sadece kayıtlı kişilerin dahil olacağı bir ortam:** Misafir girişi yok. Tüm veri akışı Supabase Auth ve PostgreSQL Row Level Security (RLS) ile korunuyor. Üstelik iki yönlü izin sistemi ekledim: biri sizi izinsiz gruba ekleyemiyor, davet onayı gerekiyor.
> 3. **Mesaj ve dosya paylaşımı:** Markdown, kod bloğu, sesli/görüntülü mesajların yanında 500 MB'a kadar PDF, video, belge, arşiv ve APK paylaşılabiliyor; dosyalar tarayıcı açılmadan doğrudan telefonun kendi uygulamasıyla açılıyor.
> 4. **Bulut veritabanı kullanımı:** Tüm ilişkisel veriler Supabase PostgreSQL'de, büyük dosyalar veritabanını şişirmemek için Backblaze B2 S3 nesne depolamada, çevrimdışı veriler ise yerel Drift SQLite veritabanında tutuluyor."

### Slayt 3 — Sistem Mimarisi
> "Mimariyi 3 katmanda kurguladım: İstemcide Flutter, Riverpod, GoRouter ve Drift SQLite; bulut tarafında Supabase PostgreSQL, Realtime, RLS ve Deno Edge Functions; medya ve bildirim tarafında ise Backblaze B2 S3 ve Firebase Cloud Messaging (FCM)."

### Slayt 4 — Bulut Veritabanı ve Offline-First
> "Veritabanında 15'ten fazla tablo ve 11 canlı SQL migration var. İnternet kesildiğinde kullanıcı yine geçmişi okuyabiliyor ve mesaj yazabiliyor; mesajlar yerel FIFO Outbox kuyruğuna giriyor ve internet gelince çift kayıt oluşmadan sunucuya senkronize oluyor. Ayrıca RLS politikasıyla bir gruba yeni katılan kişi, katılmadan önceki eski mesajları göremiyor."

### Slayt 5 — Çok Kullanıcılı Odalar, Roller ve İki Yönlü İzin
> "Odalarda Kurucu, Yönetici ve Üye rolleri var. Kurucu gruptan ayrılırsa sahipliği başka bir üyeye devredebilir; son kişi ayrılırsa oda otomatik silinir. İki yönlü izin sistemi sayesinde hem kullanıcı 'Beni gruplara kimler ekleyebilir?' ayarını seçebiliyor hem de oda yöneticisi katılım onayı açabiliyor. Ayrıca Public odalar için 7 kategorili bir **Keşfet** sekmesi ekledim."

### Slayt 6 — Zengin Gerçek Zamanlı Mesajlaşma
> "Mesajlaşma tarafında WhatsApp ve Telegram'ın sevilen özelliklerini topladım: Markdown ve kopyalanabilir kod blokları, tüm klavye emojileriyle tepki, mesaj sabitleme, canlı Alt Tartışmalar (Thread), 40-bar ileri-geri sarılabilen sesli mesajlar, çerçevesiz dairesel video notları, parıltılı spoiler, hediye paketi, anket/quiz, kontrol listesi, etkinlik ve çizim tahtası."

### Slayt 7 — 500 MB Dosya Paylaşımı ve Tarayıcısız Yerel Açma
> "Büyük dosyaları veritabanına koymak yerine Backblaze B2 S3'e bağladım. `r2-presign` Edge Function her yükleme ve indirmede kullanıcının JWT'sini ve o odanın üyesi olduğunu doğrulayıp AWS SigV4 imzalı geçici URL üretiyor. Dosyaya tıklandığında Chrome veya ham URL açılmıyor; dosya uygulama içinde `.nomedia` gizli önbelleğe inip `open_filex` ile doğrudan telefonun kendi uygulamasıyla açılıyor."

### Slayt 8 — Canlı Push Bildirimler ve Oyunlaştırma
> "Bildirimler tamamen veritabanı tetikleyicileriyle çalışıyor. Yeni mesaj, grup daveti veya katılım isteği geldiğinde `pg_net` tetikleyicisi Vault'taki gizli anahtarla Edge Function'ı çağırıyor ve FCM HTTP v1 ile uygulama kapalıyken bile bildirim gidiyor. Bildirime basınca Deep Link ile direkt ilgili oda veya İstekler ekranı açılıyor. Ayrıca günlük Seri (Streak), XP/Seviye ve rozetlerle etkileşimi artırdım."

### Slayt 9 — Güvenlik Mimarisi
> "Güvenlikte hem sunucu hem istemci tarafını korudum. Sunucuda Zero-Trust RLS ve gizlilik duyarlı arama var. İstemcide ise dosya yüklenmeden önce ilk 12 baytlık Magic Byte imzası kontrol ediliyor; böylece adı `.pdf` yapılmış bir `.exe` bile ağa çıkmadan reddediliyor. Ek olarak biyometrik kilit, kod gizleme (`--obfuscate`) ve `allowBackup=false` aktif."

### Slayt 10 — Tasarım Sistemi ve AI Tema Stüdyosu
> "Arayüzde sıfır sabit renk kuralıyla 9 hazır tema (Karanlık, Açık, AMOLED ve 6 takım forma teması) ve yapay zeka destekli AI Tema Stüdyosu bulunuyor. Matematiksel WCAG 2.1 AA kontrast koruyucu sayesinde hiçbir temada okunmayan metin oluşmuyor."

### Slayt 11 — Mühendislik Kalitesi ve Testler
> "Kod kalitesini `dart analyze` ile 0 hata/0 uyarı seviyesinde tuttum ve 32 adet otomatik birim/widget testi yazdım. Tüm kaynak kodlar profesyonel commit geçmişiyle GitHub üzerinde yayınlandı ve imzalı Release APK üretildi."

### Slayt 12 — Canlı Demo ve Kapanış
> "Şimdi dilerseniz 2 telefon üzerinden canlı demoya geçelim: kayıtlı giriş, Keşfet & iki yönlü davet, anlık mesaj/ses/spoiler, 500 MB dosya/APK paylaşımı ve kapalıyken gelen canlı bildirimi göstereyim. Dinlediğiniz için teşekkürler, sorularınızı alabilirim."
