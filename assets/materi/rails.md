# Rails: Ikut Kebiasaan Saja

Rails percaya: kalau ikut kebiasaan, gak perlu banyak setting.

## Kenalan dulu
```bash
gem install rails
rails new halo
cd halo
bin/rails server
```

## Omongan inti: scaffold
```bash
bin/rails generate scaffold Teman nama:string umur:integer
bin/rails db:migrate
```

Dua baris, halaman tambah, ubah, hapus sudah ada.

## Dramanya
Penamaan gak sesuai aturan, Rails pura-pura gak kenal.

## PR buat kamu
Wajibkan nama diisi pakai `validates`.
