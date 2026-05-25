# Teknoloji Ürünleri Kataloğu ve Sepet Uygulaması

Bu proje, Flutter framework'ü kullanılarak geliştirilmiş modern bir mobil katalog ve sepet simülasyonu uygulamasıdır. Kullanıcıların teknolojik cihazları keşfetmesini, aramasını, detaylarını incelemesini ve sepete eklemesini sağlayan dinamik bir kullanıcı deneyimi (UX) sunar.
## 📱 Projeyi Çalıştırma Adımları

Bu projeyi yerel ortamınızda sorunsuz bir şekilde ayağa kaldırmak için aşağıdaki adımları sırasıyla uygulayınız:

### 1. Ön Gereksinimler
Sisteminizde aşağıdaki araçların kurulu ve yapılandırılmış olduğundan emin olun:
* **Flutter SDK** (En güncel kararlı sürüm)
* **Dart SDK**
* **Android Studio** (Android Emulator için) veya **VS Code** (Flutter ve Dart eklentileri kurulu şekilde)

### 2. Projeyi Klonlama
Öncelikle bu depoyu yerel bilgisayarınıza indirin. Terminali açın ve projeyi kaydetmek istediğiniz dizine giderek şu komutu çalıştırın:
```bash
git clone [https://github.com/ardaisik3/mini_katalog_uygulamasi.git](https://github.com/ardaisik3/mini_katalog_uygulamasi.git)
3. Proje Dizinine Geçiş
Klonlama işlemi tamamlandıktan sonra terminal üzerinden projenin ana klasörüne giriş yapın:

Bash
cd mini_katalog_uygulamasi
4. Bağımlılıkların Yüklenmesi
Projede kullanılan görsellerin, yazı tiplerinin ve paketlerin (pubspec.yaml) sisteme dahil edilmesi için Flutter bağımlılıklarını indirin:

Bash
flutter pub get
5. Cihaz Kontrolü ve Emulator Başlatma
Uygulamayı çalıştırmadan önce bağlı bir fiziksel cihazın veya hazırda bekleyen bir sanal telefonun (Android Emulator/iOS Simulator) açık olduğundan emin olun. Mevcut cihazları listelemek için şu komutu kullanabilirsiniz:

Bash
flutter devices
6. Uygulamayı Çalıştırma
Her şey hazır olduğunda, uygulamayı hedef cihazda derlemek ve başlatmak için aşağıdaki komutu yürütün:

Bash
flutter run

## 🚀 Öne Çıkan Özellikler

* **Dinamik Grid Görünümü:** Ürünler, mobil standartlara uygun olarak yan yana ikişerli kutular (`GridView.builder`) şeklinde listelenir.
* **Anlık Arama Fonksiyonu (Search Bar):** Kullanıcılar arama çubuğunu kullanarak listelenen ürünler arasında filtreleme yapabilir.
* **Gelişmiş Ürün Detay Sayfası:** Seçilen ürüne ait görsel, fiyat, detaylı açıklama ve teknik özellik rozetleri (`Wrap` ve `Chips` yapısı) yer alır.
* **Gerçek Zamanlı Sepet Yönetimi:** Ürünler sepete dinamik olarak eklenir, sağ üstteki sepet ikonunda bulunan sayaç anlık olarak güncellenir.
* **Sepet Hesaplama Ekranı:** Sepete eklenen ürünler listelenir, toplam tutar kuruşu kuruşuna hesaplanır ve sepeti tek tıkla boşaltma imkanı sunulur.

## 🛠️ Kullanılan Teknolojiler ve Mimari

* **Framework:** Flutter (Ver. 3.x)
* **Programlama Dili:** Dart
* **Durum Yönetimi (State Management):** `StatefulWidget` ve `setState` kullanılarak reaktif arayüz güncellemeleri sağlanmıştır.
* **UI/UX Elemanları:** Material 3 bileşenleri, `ClipRRect`, `LinearGradient`, `ListTile` ve `Navigator` yönlendirmeleri.

## 📁 Proje Dosya Yapısı

```text
lib/
└── main.dart          # Tüm uygulama akışı, ekranlar ve state yönetimi
assets/
├── kulaklik.jpg       # Ürün görselleri
├── saat.jpg
├── klavye.jpg
├── mouse.jpg
└── monitor.jpg