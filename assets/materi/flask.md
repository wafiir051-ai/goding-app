# Flask: Si Minimalis

Mulai dari kecil, tambah sendiri sesuai butuh.

## Kenalan dulu
```bash
pip install flask
flask --app halo run
```

## Omongan inti: route
```python
from flask import Flask

app = Flask(__name__)

@app.get("/sapa/<nama>")
def sapa(nama):
    return {"pesan": f"Halo {nama}"}
```

Simpan sebagai `halo.py`.

## Dramanya
Semua ditumpuk di satu file. Pecah pakai blueprint.

## PR buat kamu
Tambahkan halaman daftar buku.
