# MoodMate

**MoodMate** adalah aplikasi Flutter yang dirancang untuk menemani pengguna secara emosional melalui cuaca harian dan kutipan motivasi. Dengan desain pastel yang lembut dan UI yang menenangkan, MoodMate cocok untuk pelajar, kreator, atau siapa pun yang ingin memulai hari dengan semangat dan kenyamanan.

---

## Fitur Utama

- Menampilkan cuaca harian berdasarkan lokasi pengguna
- Menampilkan quote motivasi yang berubah sesuai mood
- Mood Selector Page: pengguna bisa memilih mood mereka (Happy, Calm, Tired, dll)

---

## Dependencies yang Digunakan

- `http` : untuk fetch data dari API  
- `provider` : state management

---

## API yang digunakan

- **OpenWeatherMap API** → untuk data cuaca (suhu, kondisi, kelembapan, dll)
- **ZenQuotes API** → untuk quote motivasi harian
Mood dan quote juga bisa disesuaikan menggunakan dummy JSON ketika API tidak terhubung

---

## Desain & Branding

- Warna utama: Pastel Peach, Sky Blue, Soft Lavender
- UI yang clean, dreamy, dan responsif
- Layout: satu halaman utama + satu halaman mood selector

---

## Struktur Project

- `models` : struktur data item favorit
- `providers` : state management
- `services` : API call untuk cuaca dan quote
- `screens` : halaman utama aplikasi (Home & mood selector)
- `widgets` : komponen UI yang reusable (weatherCard, quoteCard, moodOption)
- `theme` : warna dan gaya visual aplikasi
- `main.dart` : entry point dari aplikasi

---

## Cara Menjalankan Project

1. Pastikan API key dari OpenWeatherMap sudah aktif dan dimasukkan ke dalam service
2. Pilih device (disarankan langsung emulate ke handphone)
3. Jalankan command berikut di terminal Android Studio / Visual Studio Code:
```bash
flutter pub get
flutter run
```

Dibuat oleh:
## Evangeline Audrey Kartawahyudi (825230015)
