# Laravel: Primadona PHP

Login, database, routing, semuanya sudah disiapkan enak.

## Kenalan dulu
```bash
composer create-project laravel/laravel halo
cd halo
php artisan serve
```

## Omongan inti: route dan model
```php
use Illuminate\Support\Facades\Route;

Route::get('/sapa/{nama}', fn (string $nama) => "Halo $nama");
```

```bash
php artisan make:model Teman -m
```

## Dramanya
Masalah N+1: query dipanggil berkali-kali diam-diam. Pakai `with()`.

## PR buat kamu
Bikin halaman daftar teman dari database.
