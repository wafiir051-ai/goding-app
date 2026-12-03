# Dart: Sahabat Sejati Flutter

Dart dulu jarang diajak ngobrol. Begitu Flutter terkenal, eh dia ikut naik daun.

## Kenalan dulu
```dart
void main() {
  final nama = 'Waffir';
  print('Halo $nama');
}
```

Jalankan dengan `dart run halo.dart`.

## Omongan inti: async dan await
```dart
Future<String> ambilGosip() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Gosipnya sudah datang';
}

void main() async {
  print(await ambilGosip());
}
```

`await` itu nunggu paket sampai, baru dibuka. Dipakai tiap ambil data dari internet.

## Dramanya
Lupa `await`, yang kecetak bukan isinya tapi `Instance of Future`.

## PR buat kamu
Bikin class `Siswa`, simpan dalam list, lalu cetak nama yang nilainya paling tinggi.
