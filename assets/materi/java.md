# Java: Senior Kantor yang Banyak Aturan

Java itu senior di kantor. Ngomongnya panjang, aturannya banyak, tapi bank dan perusahaan gede masih percaya penuh.

## Kenalan dulu
Pasang JDK, bikin file `Halo.java`. Nama file wajib sama dengan nama class.

```java
public class Halo {
    public static void main(String[] args) {
        String nama = "Waffir";
        System.out.println("Halo " + nama);
    }
}
```

Jalankan dengan `java Halo.java`.

## Omongan inti: class dan object
```java
record Teman(String nama, int umur) {}

Teman budi = new Teman("Budi", 17);
System.out.println(budi.nama());
```

Class itu cetakan kue, object itu kue yang sudah jadi. `record` cetakan versi ringkas.

## Dramanya
`NullPointerException`: kamu ngobrol sama orang yang ternyata gak ada.

## PR buat kamu
Bikin record `Buku`, buat dua object, lalu cetak judulnya.
