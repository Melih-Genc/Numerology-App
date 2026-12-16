# Numeroloji Rehberi

Ad, soyad ve doğum tarihinden dört numeroloji değeri hesaplayan Türkçe bir Flutter uygulaması. Sonuçlar ayrı bir ekranda görüntülenir. Uygulama eğlence ve Flutter pratiği için hazırlanmıştır; sonuçların bilimsel geçerliliği yoktur.

| Sonuç | Girdi |
| --- | --- |
| Yaşam yolu sayısı | Doğum tarihinin rakamları |
| Kader sayısı | Ad ve soyadın tamamı |
| Ruh arzusu sayısı | Ad ve soyaddaki ünlüler |
| Kişilik sayısı | Ad ve soyaddaki ünsüzler |

## Yerelde çalıştırma

Dart 3.7.2 veya üzeri bir Dart 3 sürümüyle gelen Flutter SDK gerekir. Bir emülatör başlatın veya cihaz bağlayın ve depo kökünde çalıştırın:

~~~bash
flutter pub get
flutter run
~~~

Statik analiz: `flutter analyze`.

## Kaynak kodu

- [lib/main.dart](lib/main.dart): Uygulama başlangıcı ve tema.
- [lib/home_page.dart](lib/home_page.dart): Form, tarih seçici ve hesaplama kuralları.
- [lib/result_screen.dart](lib/result_screen.dart): Hesaplama sonuçlarının sunumu.
