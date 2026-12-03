# PHP: Digosipin Tua, Masih Laris

Banyak yang bilang PHP sudah tua. Padahal diam-diam sebagian besar website masih dia yang jalankan.

## Kenalan dulu
```php
<?php
$nama = "Waffir";
echo "Halo $nama";
```

Coba dengan `php -S localhost:8000`.

## Omongan inti: array
```php
$harga = ["kopi" => 8000, "teh" => 5000];
foreach ($harga as $menu => $rupiah) {
    echo "$menu: $rupiah\n";
}
```

Array PHP bisa jadi daftar biasa, bisa jadi kamus.

## Dramanya
Menempel input pengguna langsung ke query itu mengundang pencuri. Pakai prepared statement.

## PR buat kamu
Bikin form nama sederhana, lalu tampilkan sapaan. Bungkus keluarannya dengan `htmlspecialchars`.
