# C: Mbah Buyut yang Dekat dengan Mesin

Banyak bahasa modern kalau ditelusuri silsilahnya ketemu si mbah C. Dia ngobrolnya langsung sama memori.

## Kenalan dulu
```c
#include <stdio.h>

int main(void) {
    printf("Halo, Waffir\n");
    return 0;
}
```

Kompilasi: `cc halo.c -o halo`, lalu `./halo`.

## Omongan inti: pointer
```c
int umur = 17;
int *alamat = &umur;
*alamat = 18;
printf("%d\n", umur);
```

Pointer itu bukan orangnya, tapi alamat rumahnya. Ubah lewat alamat, penghuninya ikut berubah.

## Dramanya
Pinjam memori pakai `malloc` tapi lupa `free`. Lama-lama komputer sesak.

## PR buat kamu
Bikin program yang menjumlahkan isi array berisi lima angka.
