# Goding

Aplikasi tutorial ngoding dengan penjelasan santai "Versi Gosip". Proyek akhir Bootcamp Flutter SMK Sanbercode.

## Fitur

- Alur: logo beranimasi, lalu masuk atau daftar (email atau Google), lalu beranda. Bisa juga melihat tanpa akun
- Materi gosip buatan sendiri untuk 48 bahasa dan framework, ditambah daftar tutorial dari [DEV.to API](https://developers.forem.com/api), pencarian, dan kategori bahasa serta framework
- Versi Gosip di beranda, kartu, dan halaman artikel
- Login dan daftar dengan Firebase Authentication (email atau Google), catatan pribadi di Cloud Firestore
- Cache offline (Hive CE) dan mode gelap/terang
- Terjemahan 59 bahasa lewat layanan Google Translate publik (tidak resmi, bisa dibatasi), dengan Google ML Kit di Android sebagai cadangan

Pencarian menyaring materi Goding dan 50 artikel terbaru pada kategori yang dipilih. Artikel DEV.to umumnya berbahasa Inggris.

## Wireframe

![Wireframe](docs/wireframe/wireframe.svg)

## Struktur

`lib/app/` berisi `core`, `data`, `modules`, dan `routes` (GetX MVVM).

## Menjalankan

```bash
flutter pub get
flutter run
```

## Build rilis

```bash
flutter build apk --split-per-abi
```
