# Symfony: PHP Gaya Kantoran

Komponen Symfony sampai dipinjam banyak proyek lain.

## Kenalan dulu
```bash
composer create-project symfony/skeleton halo
```

## Omongan inti: controller
```php
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class SapaController
{
    #[Route('/sapa')]
    public function sapa(): Response
    {
        return new Response('Halo Waffir');
    }
}
```

## Dramanya
Konfigurasinya detail. Yang gak sabaran keburu cemberut.

## PR buat kamu
Tambahkan parameter nama di alamatnya.
