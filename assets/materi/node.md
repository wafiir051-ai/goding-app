# Node.js: JavaScript Keluar Rumah

Node.js ngajak JavaScript keluar dari browser buat kerja di server.

## Kenalan dulu
```javascript
import { createServer } from "node:http";

createServer((req, res) => res.end("Halo Waffir")).listen(3000);
```

Simpan sebagai `server.mjs`, jalankan `node server.mjs`.

## Omongan inti: baca file
```javascript
import { readFile } from "node:fs/promises";

const isi = await readFile("catatan.txt", "utf8");
console.log(isi);
```

## Dramanya
Hitungan berat menahan antrean semua tamu, karena jalur utamanya satu.

## PR buat kamu
Bikin server yang menjawab JSON berisi daftar tiga teman.
