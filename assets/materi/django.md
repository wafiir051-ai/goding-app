# Django: Python Bawa Koper Lengkap

Admin, login, database, semua sudah di dalam koper.

## Kenalan dulu
```bash
pip install django
django-admin startproject halo
cd halo
python manage.py runserver
```

## Omongan inti: view
```python
from django.http import HttpResponse
from django.urls import path

def sapa(request):
    return HttpResponse("Halo Waffir")

urlpatterns = [path("sapa/", sapa)]
```

## Dramanya
`DEBUG = True` di server asli sama dengan buka rahasia dapur.

## PR buat kamu
Bikin model `Catatan` dan lihat di halaman admin.
