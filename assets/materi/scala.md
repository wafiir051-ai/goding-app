# Scala: Tetangga Java yang Jago Matematika

Scala tinggal serumah JVM dengan Java, tapi gayanya lebih ringkas dan matematis.

## Kenalan dulu
```scala
@main def halo() =
  val nama = "Waffir"
  println(s"Halo $nama")
```

## Omongan inti: olah koleksi
```scala
val nilai = List(60, 80, 95)
val lulus = nilai.filter(_ >= 75)
println(lulus)
```

Garis bawah `_` artinya "si itu yang lagi diperiksa".

## Dramanya
Satu soal bisa diselesaikan dengan banyak gaya, satu tim bisa debat seharian.

## PR buat kamu
Kalikan semua angka dalam list dengan dua pakai `map`.
