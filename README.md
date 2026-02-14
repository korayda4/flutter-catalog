# Mini Katalog Uygulaması

Flutter ile geliştirilmiş modern, SOLID prensiplerine uygun bir e-katalog uygulaması.

## 📱 Özellikler

- ✅ Modern ve sade kullanıcı arayüzü
- ✅ Ürün listeleme ve detay görüntüleme
- ✅ Sepet yönetimi
- ✅ Arama ve filtreleme
- ✅ Dinamik API entegrasyonu
- ✅ Responsive tasarım
- ✅ SOLID prensiplerine uygun mimari

## 🏗️ Proje Yapısı

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_routes.dart
│   └── theme/
│       └── app_theme.dart
│
├── data/
│   ├── models/
│   │   ├── product_model.dart
│   │   └── cart_item_model.dart
│   ├── repositories/
│   │   ├── product_repository.dart
│   │   └── cart_repository.dart
│   └── services/
│       └── api_service.dart
│
├── presentation/
│   ├── pages/
│   │   ├── home/
│   │   ├── product_list/
│   │   ├── product_detail/
│   │   └── cart/
│   └── widgets/
│       ├── product_card.dart
│       ├── cart_badge.dart
│       └── custom_app_bar.dart
│
└── main.dart
```

## 🎯 SOLID Prensipleri

### 1. Single Responsibility Principle
Her sınıf ve dosya tek bir sorumluluğa sahip

### 2. Open/Closed Principle
Kod genişlemeye açık, değişikliğe kapalı

### 3. Liskov Substitution Principle
Alt sınıflar üst sınıfların yerine kullanılabilir

### 4. Interface Segregation Principle
Widget'lar sadece ihtiyaç duydukları parametreleri alır

### 5. Dependency Inversion Principle
Repository pattern ile veri kaynağı soyutlanmış

## 🚀 Kurulum

```bash
flutter pub get
flutter run
```
