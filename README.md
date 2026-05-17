# Teknoloji Ürünleri Kataloğu ve Sepet Uygulaması

Bu proje, Flutter framework'ü kullanılarak geliştirilmiş modern bir mobil katalog ve sepet simülasyonu uygulamasıdır. Kullanıcıların teknolojik cihazları keşfetmesini, aramasını, detaylarını incelemesini ve sepete eklemesini sağlayan dinamik bir kullanıcı deneyimi (UX) sunar.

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