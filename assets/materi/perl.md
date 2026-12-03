# Perl: Veteran Pengolah Teks

Perl sudah makan asam garam urusan teks. Kodenya kadang mirip sandi rahasia.

## Kenalan dulu
```perl
use strict;
use warnings;

my $nama = "Waffir";
print "Halo $nama\n";
```

## Omongan inti: regex
```perl
my $kalimat = "nomor saya 0812";
if ($kalimat =~ /(\d+)/) {
    print "ketemu $1\n";
}
```

Regex itu detektif: disuruh cari angka, ketemu.

## Dramanya
Tanpa `use strict`, salah ketik nama variabel bisa lolos diam-diam.

## PR buat kamu
Hitung berapa kali kata "gosip" muncul dalam sebuah kalimat.
