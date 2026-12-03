# Next.js: React Paket Lengkap

Next.js itu React yang sudah bawa routing dan render di server.

## Kenalan dulu
```bash
npx create-next-app@latest halo
cd halo
npm run dev
```

## Omongan inti: halaman dari folder
```jsx
export default function Tentang() {
  return <h1>Tentang Goding</h1>;
}
```

Simpan di `app/tentang/page.js`, alamat `/tentang` langsung ada.

## Dramanya
Komponen server gak bisa pakai klik. Butuh interaksi? Tulis `"use client"` di baris paling atas.

## PR buat kamu
Bikin halaman `/kontak` dan tautan ke sana pakai `Link`.
