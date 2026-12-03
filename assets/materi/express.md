# Express: Resepsionis Node

Ada permintaan datang, Express yang mengarahkan ke ruangan yang benar.

## Kenalan dulu
```bash
npm init -y
npm install express
```

## Omongan inti: route
```javascript
const express = require("express");
const app = express();

app.get("/sapa/:nama", (req, res) => {
  res.json({ pesan: `Halo ${req.params.nama}` });
});

app.listen(3000);
```

## Dramanya
Middleware lupa panggil `next()`, tamunya nunggu selamanya.

## PR buat kamu
Tambahkan route `POST` dengan `express.json()`.
