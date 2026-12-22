# İzleme Rehberi

Film, dizi, belgesel ve spor programı keşfetme, kişisel liste oluşturma ve izleme takibi amacıyla Flutter ve Dart ile geliştirilen mobil uygulama.

## Grup Bilgileri

*Grup Adı:* Dune

| Ad Soyad | Öğrenci Numarası | GitHub | Aşama 1 Görevi |
|---|---|---|---|
| Esma ÇOLAK | 240508027 | [@esroyy](https://github.com/esroyy) | Favorilerim, İzleme Listem, Kaydı Düzenle ve Ayarlar ekranları |
| Sultan DOĞAN | 242601034 | [@sultandn](https://github.com/sultandn) | Ana Sayfa, İçerik Detayı, ortak kart ve filtre çipleri |
| Berfin KURNAZ | 242601033 | [@lolig0](https://github.com/lolig0) | Gezinme, veri modeli, örnek veriler ve Arama ekranı |

## Proje Amacı

Kullanıcıların "ne izleyeyim?" sorusuna yanıt ararken notlara ve ekran görüntülerine dağılan listelerini tek bir düzenli yapıda toplamak.

## Özellikler (Aşama 1)

- *Ana Sayfa:* İçerik türüne göre filtrelenen kart görünümü
- *Arama / Liste:* Ada, türe ve kategoriye göre arama
- *İçerik Detayı:* Özet, puan, yıl, favoriye alma ve izleme durumu
- *Favorilerim:* Favorileri listeleme ve kaydırarak çıkarma
- *İzleme Listem:* "İzleyeceğim" ve "İzledim" sekmeleri
- *Kaydı Düzenle:* Durum, kişisel puan, not ve kayıt silme
- *Ayarlar:* Açık/koyu tema ve hata durumu örneği

Aşama 1'de geçici örnek veriler kullanılır. Veriler uygulama kapanınca silinir.

## Teknolojiler

- *Kullanılan:* Flutter, Dart, Material bileşenleri, NavigationBar, Navigator
- *Planlanan:* http (TMDB REST API), provider, sqflite, path, shared_preferences, cached_network_image

## Proje Yapısı

text
lib/
├── main.dart
├── data/
│   ├── mock_media.dart
│   └── store.dart
├── models/
│   └── media_item.dart
├── screens/
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── detail_screen.dart
│   ├── favorites_screen.dart
│   ├── watchlist_screen.dart
│   ├── edit_entry_screen.dart
│   └── settings_screen.dart
└── widgets/
    ├── media_card.dart
    ├── type_filter_chips.dart
    └── error_view.dart
test/
└── widget_test.dart

## Kurulum ve Çalıştırma

bash
git clone https://github.com/lolig0/izleme_rehberi
cd izleme_rehberi
flutter create . --project-name izleme_rehberi
flutter pub get
flutter run

flutter create komutu, depoda bulunmayan platform klasörlerini oluşturur.

## Kaynaklar
- Flutter Resmi Dokümantasyonu(https://docs.flutter.dev)
- Yapay zekâ asistanı (proje fikri, doküman taslağı, diyagramlar ve başlangıç kodları)

- [Flutter Resmi Dokümantasyonu](https://docs.flutter.dev)
- Yapay zekâ asistanı (proje fikri, doküman taslağı, diyagramlar ve başlangıç kodları)
