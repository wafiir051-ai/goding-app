# JavaScript: Biang Keramaian di Dunia Web

Tau gak, halaman web yang tombolnya bisa nyahut itu kerjaan JavaScript. HTML cuma bikin kerangka, CSS dandanin, nah JavaScript ini yang bikin hidup.

## Kenalan dulu
Buka Console di browser (klik kanan, Inspect), lalu ketik:

```javascript
const nama = "Waffir";
console.log(`Halo ${nama}`);
```

`const` buat yang setia gak ganti-ganti, `let` buat yang masih bisa berubah pikiran.

## Omongan inti: fungsi
```javascript
const sapa = (orang) => `Eh ${orang}, udah denger belum?`;
console.log(sapa("Budi"));
```

Fungsi itu tukang gosip bayaran: dikasih nama, pulang bawa kalimat.

## Dramanya
`1 + "1"` hasilnya `"11"`, bukan 2. Dan pakai `===`, jangan `==`, biar tipe data ikut diperiksa.

## PR buat kamu
Bikin fungsi yang menerima harga dan mengembalikan harga setelah diskon 10 persen.
