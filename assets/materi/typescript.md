# TypeScript: JavaScript yang Sudah Tobat

Kabarnya ada JavaScript yang capek ribut gara-gara salah tipe, lalu hijrah jadi TypeScript. Sekarang tiap barang dikasih label.

## Kenalan dulu
```bash
npm install -D typescript
npx tsc halo.ts
```

`tsc` memeriksa kodemu lalu mengubahnya jadi JavaScript biasa.

## Omongan inti: tipe
```typescript
interface Teman {
  nama: string;
  umur: number;
}

const budi: Teman = { nama: "Budi", umur: 17 };
console.log(budi.nama);
```

`interface` itu formulir. Isian kurang atau salah jenis, langsung ditegur sebelum program jalan.

## Dramanya
Ada yang dikit-dikit pakai `any`. Itu sama aja nyopot label, buat apa hijrah?

## PR buat kamu
Bikin tipe `Produk` berisi nama dan harga, lalu hitung total dari tiga produk.
