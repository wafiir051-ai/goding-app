# SQL: Tukang Tanya ke Database

Mau tahu siapa belanja paling banyak? Suruh SQL yang nanya ke database.

## Kenalan dulu
```sql
CREATE TABLE teman (id INTEGER PRIMARY KEY, nama TEXT, umur INTEGER);
INSERT INTO teman (nama, umur) VALUES ('Budi', 17), ('Citra', 18);
```

## Omongan inti: SELECT
```sql
SELECT nama FROM teman
WHERE umur >= 18
ORDER BY nama;
```

Bacanya: ambil nama, dari daftar teman, yang umurnya cukup, urutkan.

## Dramanya
`DELETE FROM teman;` tanpa `WHERE` menghapus semuanya. Satu kantor bisa hening.

## PR buat kamu
Hitung jumlah teman per umur pakai `GROUP BY`.
