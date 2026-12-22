<<<<<<< HEAD
# İzleme Rehberi

Film ve dizi keşfetme, kişisel liste oluşturma ve izleme takibi amacıyla Flutter ve Dart kullanılarak geliştirilen mobil uygulama.

## Grup Bilgileri
- **Grup Adı:** Dune
- **Üyeler:**
  - Esma ÇOLAK— 240508027 — `@esroyy`
  - Sultan DOĞAN — 242601034 — `@sultandn`
  - Berfin KURNAZ — 242601033 — `@lolig0`

## Proje Amacı ve Kapsamı
Kullanıcıların "ne izleyeyim?" sorusuna yanıt ararken notlara veya ekran görüntülerine dağılan listelerini tek bir düzenli yapıda toplaması hedeflenmektedir.
- **Aşama 1 Kapsamı:** 6 ekranın temel arayüzleri, `NavigationBar` ve `Navigator` tabanlı ekran geçişleri, geçici örnek veriler (`mock_media.dart`) ve açık/koyu tema geçişi yer alır.
- **Sonraki Aşamalar:** TMDB REST API entegrasyonu, `Provider` ile durum yönetimi, `sqflite` ile kalıcı liste depolama ve `shared_preferences` ile kalıcı tema tercihi eklenecektir.

## Temel Özellikler (Aşama 1)
- **Ana Sayfa:** Tür çipleriyle filtreleme ve 2 sütunlu `GridView` kart yapısı
- **Arama / Liste:** İçerik adına göre arama ve Film/Dizi/Tümü ayrımı
- **İçerik Detayı:** Afiş alanı, özet, puan, yıl, tür bilgisi; favoriye alma ve "İzleyeceğim / İzledim" işaretleme
- **Favorilerim:** Favori içerikleri listeleme ve kaydırarak (`Dismissible`) çıkarma
- **İzleme Listem:** "İzleyeceğim" ve "İzledim" sekmeleri, durum taşıma ve silme
- **Ayarlar:** Açık/koyu tema geçişi

## Kullanılan ve Planlanan Teknolojiler
- **Mevcut (Aşama 1):** Flutter, Dart, Material 3 (`NavigationBar`, `Navigator`)
- **Planlanan Paketler:** `http`, `provider`, `sqflite`, `path`, `shared_preferences`, `cached_network_image`
- **Planlanan Veri Kaynağı:** TMDB (The Movie Database) REST API *(API anahtarı güvenlik nedeniyle repoya eklenmez)*

## Proje Klasör Yapısı
```text
lib/
├── main.dart
├── data/mock_media.dart
├── models/media_item.dart
├── screens/
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── detail_screen.dart
│   ├── favorites_screen.dart
│   ├── watchlist_screen.dart
│   └── settings_screen.dart
└── widgets/media_card.dart
=======
# FilmDolabı
Film, dizi, belgesel ve spor programı keşfetme ve izleme takibi uygulaması.

## Grup: Dune
- Esma Çolak (esroyy)
- Sultan Doğan (sultandn)
- Berfin Kurnaz (lolig0)

## Özellikler
Listeleme, arama, filtreleme, detay, favoriler, izleme listesi, puan ve not, açık/koyu tema.
Aşama 1 örnek veri kullanır; veriler uygulama kapanınca silinir.

## Teknolojiler
Flutter, Dart. Planlanan: http (TMDB), provider, sqflite, path, shared_preferences, cached_network_image.

## Çalıştırma
1. `git clone https://github.com/lolig0/izleme_rehberi`
2. `cd izleme_rehberi`
3. `flutter create . --project-name izleme_rehberi` (platform klasörleri yoksa)
4. `flutter pub get`
5. `flutter run`

## Kaynaklar
Flutter dokümantasyonu; yapay zekâ asistanı (başlangıç kodları).
>>>>>>> 36125ae (Proje dosyalari eklendi)
