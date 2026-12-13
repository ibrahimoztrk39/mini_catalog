# Mini Catalog App

Flutter ve Dart kullanılarak geliştirilmiş basit bir ürün katalog mobil uygulamasıdır. Kullanıcılar ürünleri görüntüleyebilir, ürün detaylarını inceleyebilir, arama yapabilir ve alışveriş sepetini yönetebilir.

## Özellikler

- **Ürün Listeleme:** Ürünleri iki sütunlu GridView yapısında görüntüleme.
- **Ürün Detayları:** Ürün görsellerini, açıklamalarını ve fiyatlarını görüntüleme.
- **Alışveriş Sepeti:** Sepete ürün ekleme, ürün silme ve toplam fiyat hesaplama.
- **Ürün Arama:** Ürünleri isimlerine göre arama.
- **Fiyat Sıralama:** Ürünleri fiyatlarına göre artan sırada sıralama.
- **JSON Veri Yönetimi:** Ürün bilgilerini yerel JSON dosyasından yükleme.
- **Sayfa Geçişleri:** Navigator, Named Routes ve Route Arguments kullanımı.
- **Görsel Yönetimi:** Yerel ürün görsellerini kullanma.

## Kullanılan Teknolojiler

- Flutter SDK: 3.50.3
- Dart
- JSON
- Material Design

## Proje Yapısı

```text
mini_catalog/
├── assets/
│   └── images/
│       ├── headphones.png
│       ├── watch.png
│       ├── mouse.png
│       └── keyboard.png
├── lib/
│   ├── data/
│   │   ├── products.dart
│   │   ├── products.json
│   │   └── product_service.dart
│   ├── models/
│   │   └── product.dart
│   ├── providers/
│   │   └── cart.dart
│   ├── screens/
│   │   ├── cart_screen.dart
│   │   ├── product_detail_screen.dart
│   │   └── search_screen.dart
│   └── main.dart
├── screenshots/
│   ├── home.png
│   ├── product_detail.png
│   ├── cart.png
│   └── search.png
├── pubspec.yaml
└── README.md
```

## Kurulum ve Çalıştırma

1. Projeyi bilgisayarınıza indirin:

```bash
git clone https://github.com/ibrahimoztrk39/mini_catalog.git
```

2. Proje klasörüne girin:

```bash
cd mini_catalog
```

3. Gerekli bağımlılıkları yükleyin:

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
