# Goding

Aplikasi tutorial ngoding dengan penjelasan santai "Versi Gosip". Proyek akhir Bootcamp Flutter SMK Sanbercode.

## Fitur

- Daftar tutorial dari [DEV.to API](https://developers.forem.com/api), pencarian, dan kategori bahasa serta framework
- Versi Gosip: penjelasan singkat berbahasa Indonesia untuk tiap kategori
- Login dan daftar dengan Firebase Authentication (email atau Google), catatan pribadi di Cloud Firestore
- Cache offline (Hive CE) dan mode gelap/terang
- Terjemahan di perangkat (Google ML Kit) dengan 59 bahasa, khusus Android. Model bahasa diunduh saat pertama dipakai

Pencarian menyaring 50 artikel terbaru pada kategori yang dipilih. Artikel DEV.to umumnya berbahasa Inggris.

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
