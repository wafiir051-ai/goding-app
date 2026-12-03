# Flutter: Sekali Masak, Tersaji di Banyak Piring

Satu kode Dart, jadi aplikasi Android, iOS, sampai web. Itu kenapa Flutter diomongin terus.

## Kenalan dulu
```bash
flutter create halo
cd halo
flutter run
```

## Omongan inti: widget
```dart
class Sapaan extends StatelessWidget {
  const Sapaan({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Halo Waffir'));
  }
}
```

Semua yang kelihatan di layar itu widget, disusun kayak balok mainan.

## Dramanya
Widget bersarang terlalu dalam. Pecah jadi widget kecil sebelum kurungnya antre panjang.

## PR buat kamu
Bikin tombol yang menambah angka setiap ditekan, pakai `StatefulWidget`.
