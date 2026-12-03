# Astro: Doyan Konten

Astro cocok buat blog dan situs konten. JavaScript cuma dikirim kalau perlu.

## Kenalan dulu
```bash
npm create astro@latest
```

## Omongan inti: file astro
```astro
---
const teman = ["Andi", "Budi"];
---
<ul>
  {teman.map((nama) => <li>{nama}</li>)}
</ul>
```

Di antara garis tiga itu dapurnya, di bawahnya sajiannya.

## Dramanya
Tombol dari React diam saja? Tambahkan `client:load`.

## PR buat kamu
Bikin halaman daftar bacaan favorit.
