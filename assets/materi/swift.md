# Swift: Orang Dalam di Komplek Apple

Mau bikin aplikasi iPhone? Kenalan dulu sama Swift. Dia anak kesayangan Apple.

## Kenalan dulu
Buka Xcode, pilih Playground, lalu tulis:

```swift
let nama = "Waffir"
print("Halo \(nama)")
```

`let` tetap, `var` boleh berubah.

## Omongan inti: optional
```swift
var julukan: String? = nil

if let isi = julukan {
    print(isi)
} else {
    print("Belum ada julukan")
}
```

Optional itu kotak yang bisa ada isinya bisa kosong. `if let` buka kotaknya baik-baik.

## Dramanya
Tanda `!` artinya "aku yakin ada isinya". Kalau ternyata kosong, aplikasi langsung crash.

## PR buat kamu
Bikin struct `Hewan` dengan nama dan suara, lalu cetak keduanya.
