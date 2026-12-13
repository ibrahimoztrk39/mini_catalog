
# Mini Catalog App

Flutter ve Dart kullanılarak geliştirilmiş basit bir ürün katalog mobil uygulamasıdır.

## Özellikler

- **Ürün Listeleme:** Ürünleri iki sütunlu GridView yapısında görüntüler.
- **Ürün Detayları:** Ürün görsellerini, açıklamalarını ve fiyatlarını gösterir.
- **Alışveriş Sepeti:** Sepete ürün ekleme, ürün silme ve toplam fiyat hesaplama.
- **Ürün Arama:** Ürünleri isimlerine göre arama.
- **Fiyat Sıralama:** Ürünleri fiyatlarına göre sıralama.
- **JSON Veri Yönetimi:** Ürün bilgilerini yerel JSON dosyasından yükleme.
- **Sayfa Geçişleri:** Navigator ve Route Arguments kullanarak sayfalar arasında geçiş.
- **Görsel Yönetimi:** Yerel ürün görsellerini kullanma.

## Kullanılan Teknolojiler

- Flutter
- Dart
- JSON
- Material Design

## Proje Yapısı

```text
lib/
├── data/
│   ├── products.dart
│   ├── products.json
│   └── product_service.dart
├── models/
│   └── product.dart
├── providers/
│   └── cart.dart
├── screens/
│   ├── cart_screen.dart
│   ├── product_detail_screen.dart
│   └── search_screen.dart
└── main.dart

assets/
└── images/
    ├── headphones.png
    ├── watch.png
    ├── mouse.png
    └── keyboard.png
```

## Kurulum ve Çalıştırma

1. Projeyi bilgisayarınıza indirin:

```bash
git clone GITHUB_REPOSITORY_URL
```

2. Proje klasörüne girin:

```bash
cd mini_catalog
```

3. Gerekli paketleri yükleyin:

```bash
flutter pub get
```

4. Uygulamayı çalıştırın:

```bash
flutter run
```

## Ekran Görüntüleri

### Ana Sayfa
![Ana Sayfa](screenshots/home.png)

### Ürün Detayları
![Ürün Detayları](screenshots/product_detail.png)

### Alışveriş Sepeti
![Alışveriş Sepeti](screenshots/cart.png)

### Ürün Arama
![Ürün Arama](screenshots/search.png)



## Geliştirici

Bu proje, Mobil Uygulama Geliştirme eğitimi kapsamında Flutter kullanılarak geliştirilmiştir.
