# FastAPI: Ngebut dan Rajin Dokumentasi

Tulis tipe data dengan benar, dokumentasi API jadi sendiri.

## Kenalan dulu
```bash
pip install "fastapi[standard]"
fastapi dev halo.py
```

## Omongan inti: validasi otomatis
```python
from fastapi import FastAPI

app = FastAPI()

@app.get("/kuadrat/{angka}")
def kuadrat(angka: int):
    return {"hasil": angka * angka}
```

Buka `/docs`, sudah ada halaman uji coba.

## Dramanya
Fungsi `async` yang isinya menunggu dengan cara lama bikin semua ikut lambat.

## PR buat kamu
Bikin endpoint `POST` dengan model Pydantic.
