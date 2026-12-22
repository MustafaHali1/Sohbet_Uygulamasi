# Direct — Marka Kimliği, Tasarım Sistemi ve Geliştirici Rehberi

> **Antigravity / AI Geliştirme Notu:** Bu dosya, **Direct** mesajlaşma uygulamasının tek doğruluk kaynağıdır (Single Source of Truth). Tüm UI bileşenleri, temalar (Aydınlık, Karanlık, AMOLED), tipografi, RTL (Arapça) desteği, ikonografi, mikro-metinler ve **hareket/animasyon dili** bu belgedeki kurallara göre uygulanmalıdır.

## 1. Marka Özü ve Konumlandırma

* **Uygulama Adı:** Direct

* **Kategori:** Hızlı, güvenli ve kişiselleştirilebilir modern mesajlaşma uygulaması.

* **Temel Vaat:** Dolambaçsız, göz yormayan, gereksiz kalabalıktan arınmış ve tam kontrolü kullanıcıya veren iletişim deneyimi.

* **Görsel İlham:** Orta Doğu / Filistin bayrağının dört temel rengi (**Yeşil, Siyah, Beyaz, Kırmızı**), uzun süreli ekran kullanımında göz yormayacak modern arayüz tonlarına dengelenmiştir.

* **Marka Kişiliği:** Hızlı, net, güvenilir, sade ve güçlü.

## 2. Logo ve Uygulama İkonu (Üretime Hazır SVG)

### Tasarım Mantığı

* **Yeşil Gövde (`#13854E`):** Konuşma balonu + ileriye dönük yön formu.

* **Beyaz İç Kesim (`#FAFAFA`):** Hız ve doğrudan hedefe ulaşma (chevron ok).

* **Kırmızı Uç Vurgusu (`#D62839`):** Anlık bildirim, enerji ve sohbet serisi (streak) imzası.

* **Zemin (`#0A0A0A` / `#1C1C1E`):** AMOLED siyah / koyu kömür zemin.

### 2.1. Uygulama İkonu (Adaptive / Launcher SVG)

```svg
<svg width="512" height="512" viewBox="0 0 512 512" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect width="512" height="512" rx="112" fill="#0A0A0A" />
  <path d="M124 176C124 142.863 150.863 116 184 116H296L388 208V264L296 356H196L136 396V344C128.4 333.2 124 320.1 124 306V176Z" fill="#13854E" />
  <path d="M214 172H262L326 236L262 300H214L278 236L214 172Z" fill="#FAFAFA" />
  <rect x="366" y="214" width="32" height="32" rx="4" transform="rotate(45 366 214)" fill="#D62839" />
</svg>
```

### 2.2. Tek Renk (Monokrom) Bildirim İkonu (Android Status Bar)

* Yalnızca `#FAFAFA` (beyaz) dolgu kullanılır; kırmızı elmas ve yeşil gövde tek parça negatif boşluklu beyaz silüete indirgenir.

## 3. Renk Sistemi (Design Tokens)

### 3.1. Semantik Renk Tablosu

| Token Adı | AMOLED / Karanlık Mod | Aydınlık Mod | Kullanım Alanı | 
| ----- | ----- | ----- | ----- | 
| `bg_primary` | `#0A0A0A` | `#FAFAFA` | Ana ekran ve sohbet arka planı | 
| `bg_surface` | `#1C1C1E` | `#F1F3F5` | Gelen mesaj balonu, kartlar, alt menü, arama çubuğu | 
| `bg_elevated` | `#26262A` | `#FFFFFF` | Onay pencereleri, spoiler/efekt seçici, açılır menüler | 
| `brand_primary` | `#13854E` | `#13854E` | Gönderilen mesaj balonu, ana butonlar, çevrimiçi nokta | 
| `brand_primary_hover` | `#0E6A3D` | `#0E6A3D` | Basılı durum (pressed state) ve koyu vurgular | 
| `brand_accent` | `#D62839` | `#D62839` | Okunmamış rozet, gün serisi (streak) alevi, silme/engelleme onayı | 
| `text_primary` | `#FAFAFA` | `#111827` | Ana metinler, kişi/oda adları, başlıklar | 
| `text_secondary` | `#9CA3AF` | `#6B7280` | Saat bilgisi, son görülme, rehber alt etiketi, pasif ikonlar | 
| `border_subtle` | `#2C2C2E` | `#E5E7EB` | Sohbet listesi ayırıcıları, ince kart kenarlıkları | 
| `tick_delivered` | `#9CA3AF` | `#9CA3AF` | Tek ve çift gri tik (sunucuya / cihaza ulaştı) | 
| `tick_read` | `#38BDF8` | `#0284C7` | Çift mavi tik (okundu — yeşil balon üstünde net kontrast) | 

### 3.2. Hazır CSS Değişkenleri (`tokens.css`)

```css
:root {
  --bg-primary: #FAFAFA;
  --bg-surface: #F1F3F5;
  --bg-elevated: #FFFFFF;
  --brand-primary: #13854E;
  --brand-primary-pressed: #0E6A3D;
  --brand-accent: #D62839;
  --text-primary: #111827;
  --text-secondary: #6B7280;
  --border-subtle: #E5E7EB;
  --tick-delivered: #9CA3AF;
  --tick-read: #0284C7;
}

[data-theme="dark"],
[data-theme="amoled"] {
  --bg-primary: #0A0A0A;
  --bg-surface: #1C1C1E;
  --bg-elevated: #26262A;
  --brand-primary: #13854E;
  --brand-primary-pressed: #0E6A3D;
  --brand-accent: #D62839;
  --text-primary: #FAFAFA;
  --text-secondary: #9CA3AF;
  --border-subtle: #2C2C2E;
  --tick-delivered: #9CA3AF;
  --tick-read: #38BDF8;
}
```

### 3.3. JSON Token Yapısı (Flutter / React Native / Android)

```json
{
  "brand": {
    "primary": "#13854E",
    "primaryPressed": "#0E6A3D",
    "accent": "#D62839"
  },
  "amoled": {
    "bgPrimary": "#0A0A0A",
    "bgSurface": "#1C1C1E",
    "bgElevated": "#26262A",
    "textPrimary": "#FAFAFA",
    "textSecondary": "#9CA3AF",
    "borderSubtle": "#2C2C2E"
  },
  "light": {
    "bgPrimary": "#FAFAFA",
    "bgSurface": "#F1F3F5",
    "bgElevated": "#FFFFFF",
    "textPrimary": "#111827",
    "textSecondary": "#6B7280",
    "borderSubtle": "#E5E7EB"
  }
}
```

## 4. Tipografi ve 7 Dil (RTL Dahil) Stratejisi

Desteklenen diller: **Türkçe (TR), İngilizce (EN), Arapça (AR), İspanyolca (ES), Rusça (RU), Fransızca (FR), Almanca (DE)**.

### Font Ailesi Eşleşmeleri

* **Başlıklar & Marka Adı:** `Plus Jakarta Sans` (SemiBold 600, Bold 700)

* **Gövde & Mesajlar (Latin + Kiril):** `Inter` (Regular 400, Medium 500, SemiBold 600)

* **Arapça (RTL):** `IBM Plex Sans Arabic` (Regular 400, Medium 500, Bold 700)

* **Sayısal / Teknik Veriler:** `IBM Plex Mono` (Medium 500) — Saatler, 500 MB Dosya Kasası boyutları, AI Tema Stüdyosu geri sayım sayacı (`04:59:12`), oda davet kodları.

### Tipografi Ölçeği

* **Ekran Başlığı (App Bar):** `22px / 22sp` — Bold (`line-height: 1.25`)

* **Kişi / Oda Adı:** `16px / 16sp` — SemiBold (`line-height: 1.3`)

* **Mesaj Balonu Metni:** `15px / 15sp` — Regular (`line-height: 1.38`)

* **Alt Bilgi / Zaman / Son Görülme:** `11px / 11sp` — Medium (`line-height: 1.2`)

### RTL (Arapça) Kuralları

* Dil `ar` seçildiğinde tüm yerleşim `dir="rtl"` olarak aynalanır.

* Gönderilen mesaj balonları sola, gelen mesaj balonları sağa yaslanır; `4dp` kuyruk köşesi yön değiştirir.

* Geri okları ve yanıtlama kaydırma (swipe-to-reply) yönleri RTL'ye uygun olarak ters çevrilir.

## 5. Arayüz (UI) Bileşen Kuralları

### Köşe Yuvarlatma (Border Radius)

* **Mesaj Balonları:** `18dp` (gönderenin yönündeki alt köşe `4dp`).

* **Kartlar, Onay Pencereleri, AI Tema Kartları:** `16dp`.

* **Arama Çubuğu & Mesaj Yazma Alanı:** `24dp` (tam hap / pill form).

* **Profil Fotoğrafları:** Tam daire (`9999px`), çevrimiçi yeşil nokta (`#13854E`) sağ altta `2dp` arka plan çerçeveli.

### İkonografi

* **Stil:** `2px` çizgi kalınlığı, yuvarlatılmış uçlu (Rounded Stroke) — `Lucide Icons` veya `Material Symbols Rounded`.

### Uygulama Özelliklerinin Görsel Standartları

1. **Kendine Mesaj Alanı:** Sohbet listesinin en üstünde sabitlenebilir; `bg_surface` zemin üstünde `brand_primary` (`#13854E`) yer imi/not ikonu.

2. **Teslim & Okunma Tikleri:**

   * Tek gri tik (`#9CA3AF`): Sunucuya ulaştı.

   * Çift gri tik (`#9CA3AF`): Karşı cihaza ulaştı.

   * Çift mavi tik (`#38BDF8` / `#0284C7`): Okundu.

3. **Spoiler Mesaj:** Üzeri hareketli nokta dokulu kapalı kapsül; dokununca yumuşak dağılma animasyonuyla açılır.

4. **Sessiz Gönderim:** Mesaj saatinin yanında minik sessiz zil ikonu.

5. **Canlı Seri (Streak):** Oda/sohbet başlığında `brand_accent` (`#D62839`) alev ikonu + gün sayısı.

6. **AI Tema Stüdyosu:** Yeşil-beyaz kıvılcım ikonu, günlük `5/5` kullanım ilerleme çubuğu ve `IBM Plex Mono` sıfırlanma geri sayımı.

7. **Onay Koruması (Modal):** Çıkış, mesaj/grup silme, engelleme, arşivleme ve kota kullanımında zorunlu onay penceresi. Yıkıcı aksiyon butonu her zaman `brand_accent` (`#D62839`), iptal butonu `bg_surface`.

## 6. Ses Tonu ve UX Mikro-Metinler

| Alan | Türkçe (TR) | İngilizce (EN) | Arapça (AR) | 
| ----- | ----- | ----- | ----- | 
| **Açılış Sloganı** | Dolambaçsız iletişim. | Messaging, made direct. | تواصل مباشر، بلا تعقيد. | 
| **Bağlantı Durumu Çubuğu** | Bağlantı bekleniyor — yeniden bağlanılıyor... | Waiting for network — reconnecting... | في انتظار الاتصال — جارٍ إعادة الاتصال... | 
| **Biyometrik Kilit** | Sohbetlerin güvende. Devam etmek için doğrula. | Your chats are locked. Verify to continue. | محادثاتك محمية. تحقق للمتابعة. | 
| **AI Tema Stüdyosu** | Aklındaki ortamı yaz, sohbetini saniyeler içinde baştan yarat. | Describe your vibe and generate a custom chat theme in seconds. | صف الأجواء التي تريدها وأنشئ ثيم محادثة خاصاً بك في ثوانٍ. | 
| **Onay Koruması (Silme)** | Bu mesaj herkesten kalıcı olarak silinecek. Emin misin? | This message will be permanently deleted for everyone. Are you sure? | سيتم حذف هذه الرسالة نهائياً لدى الجميع. هل أنت متأكد؟ | 

## 7. Mağaza (Google Play / App Store) Tanıtım Seti

### Kısa Açıklama (80 Karakter)

* **TR:** Hızlı, güvenli, AI temalı ve tam gizlilik sunan modern sohbet.

* **EN:** Fast, secure messaging with AI themes and total privacy control.

* **AR:** مراسلة سريعة وآمنة، ثيمات بالذكاء الاصطناعي وخصوصية كاملة.

### Mağaza Ekran Görüntüsü (Screenshot) Akışı (5 Kart)

1. **Kart 1 (Ana Vaat):** *"Dolambaçsız, hızlı ve göz yormayan sohbet."* — AMOLED Karanlık & Aydınlık mod yan yana sohbet ekranı.

2. **Kart 2 (Zengin Mesajlaşma):** *"Ses, video notu, çizim ve 500 MB dosya kasası."* — Dalga formlu sesli mesaj, dairesel video notu ve çizim önizlemesi.

3. **Kart 3 (AI Tema Stüdyosu):** *"Aklındaki tarzı yaz, sohbetini baştan yarat."* — AI Tema Stüdyosu prompt ekranı ve üretilmiş özel tema.

4. **Kart 4 (Tam Gizlilik):** *"Kontrol tamamen sende."* — Parmak izi/yüz tanıma kilidi ve detaylı gizlilik anahtarları.

5. **Kart 5 (Topluluk & Keşfet):** *"Odalar, anketler, etkinlikler ve gün serileri."* — Halka açık odalar, anket kartı ve streak rozeti.

## 8. Hareket, Animasyon ve Dinamik Renk Rehberi (Motion System)

Direct'in hareket dili **"Keskin, Akıcı ve Anlık"** hissettirmelidir. Yavaş, ağır veya kullanıcıyı bekleten animasyonlar yasaktır; her etkileşim `60–120fps` akıcılığında ve fiziksel tepkili (spring) olmalıdır.

### 8.1. Temel Zamanlama ve Eğri Token'ları (Motion Tokens)

| Token | Süre / Fizik | Eğri (Easing) | Kullanım Alanı | 
| ----- | ----- | ----- | ----- | 
| `motion_instant` | `120ms` | `cubic-bezier(0.2, 0, 0, 1)` | Buton basma (scale `0.96`), tik rengi değişimi, switch aç/kapa | 
| `motion_fast` | `220ms` | `cubic-bezier(0.22, 1, 0.36, 1)` | Mesaj balonu girişi, emoji tepkisi, bildirim rozeti | 
| `motion_standard` | `320ms` | `cubic-bezier(0.16, 1, 0.3, 1)` | Ekran geçişleri, alt sayfa (bottom sheet), onay modalı | 
| `motion_spring` | `stiffness: 380, damping: 28` | Yaylanma (Spring) | Kaydırarak yanıtlama (swipe-to-reply), ses kaydı kilitleme | 
| `motion_ambient` | `6000ms` (sonsuz döngü) | `ease-in-out` | AI Tema Stüdyosu arka plan derinliği, spoiler shimmer dokusu | 

### 8.2. Ekran ve Bileşen Bazlı Animasyon Kuralları

1. **Açılış (Splash) Animasyonu (`450ms`):**

   * Yeşil konuşma balonu `scale(0.88) -> scale(1)` ve `opacity(0 -> 1)` ile belirir.

   * Beyaz chevron ok soldan sağa `12px` kayarak yerine oturur (`180ms` gecikme).

   * Kırmızı elmas uç (`#D62839`) son `120ms`'de hafifçe parlayıp (pulse) sabitlenir.

2. **Mesaj Gönderme & Alma:**

   * Gönderilen mesaj, yazma çubuğundan yukarı doğru `translateY(14px -> 0)` ve `scale(0.95 -> 1)` ile `motion_fast` hızında akar.

   * Kaydırarak yanıtlama (Swipe-to-Reply): Mesaj balonu parmakla `56px`'e kadar sürüklenir; eşik geçildiğinde hafif titreşim (haptic feedback) verir, yanıtlama ikonu büyür ve bırakıldığında `motion_spring` ile yerine geri yaylanır.

3. **Tema & Dinamik Renk Geçişi:**

   * Aydınlık / Karanlık / AMOLED veya AI Tema değişiminde ekran aniden kesilmez; kullanıcının dokunduğu noktadan dışa doğru yayılan dairesel geçiş (`circular reveal`, `350ms`) veya yumuşak cross-fade (`280ms`) uygulanır.

   * **Dinamik Arka Plan Derinliği:** AMOLED modda sohbet arka planı saf `#0A0A0A` kalır; ancak AI Tema Stüdyosu, Biyometrik Kilit ve Keşfet ekranlarında üst kenarda çok hafif (%6–%8 opaklıkta) `brand_primary` (`#13854E`) nefes alan ortam ışığı (ambient radial glow) bulunur.

4. **Özel Etkileşimler:**

   * **Spoiler Mesaj:** Kapalıyken üzerinde yavaşça akan parçacık/shimmer dokusu vardır. Dokunulduğunda parçacıklar `240ms` içinde dağılır ve metin netleşir.

   * **Gün Serisi (Streak):** Alev ikonu (`#D62839`) yeni gün serisi kazanıldığında `scale(1 -> 1.25 -> 1)` ile bir kez zıplar ve hafif kırmızı ışıltı verir.

   * **Yazıyor / Ses Kaydediyor:** Üç nokta dalga halinde (`stagger: 90ms`), ses kaydı sırasında mikrofon butonu etrafında `brand_primary` (`#13854E`) ses şiddetine duyarlı nabız halkası genişler.

5. **Erişilebilirlik (Reduce Motion):**

   * İşletim sisteminde *"Hareketi Azalt / Reduce Motion"* açıksa tüm yaylanma, kaydırma ve dairesel geçişler otomatik olarak `150ms` basit opaklık (`opacity`) geçişine düşürülür.

## 9. Antigravity İçin Hızlı Uygulama Talimatı

Bu projede yeni bir ekran veya bileşen oluştururken şu kurallara uy:

1. Renkleri asla sabit (hardcoded) yazma; Bölüm 3'teki semantik token'ları (`bg_primary`, `bg_surface`, `brand_primary`, `brand_accent` vb.) kullan.

2. Varsayılan karanlık tema olarak gerçek AMOLED siyahı (`#0A0A0A`) kullan.

3. Tüm metinleri yerelleştirme (i18n) anahtarlarıyla yaz ve Arapça (`ar`) için RTL düzenini koru.

4. Silme, engelleme, çıkış yapma ve AI kota kullanımı gibi tüm kritik aksiyonlarda Bölüm 5'teki Onay Koruması modalını tetikle.

5. Tüm ekran geçişleri, mesaj balonları, tema değişimleri ve özel etkileşimler (spoiler, streak, swipe-to-reply) için Bölüm 8'deki **Motion System** sürelerini ve eğrilerini birebir uygula; `prefers-reduced-motion` desteğini ekle.