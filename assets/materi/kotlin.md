# Kotlin: Adik Java yang Gak Mau Ribet

Gosipnya, Kotlin lahir karena orang capek nulis Java kepanjangan. Sekarang anak Android pada nempel ke dia.

## Kenalan dulu
```kotlin
fun main() {
    val nama = "Waffir"
    println("Halo $nama")
}
```

`val` gak bisa diganti, `var` bisa.

## Omongan inti: data class dan null
```kotlin
data class Teman(val nama: String, val julukan: String?)

fun main() {
    val budi = Teman("Budi", null)
    println(budi.julukan ?: "belum punya julukan")
}
```

Tanda `?` artinya "boleh kosong". `?:` itu cadangan kalau beneran kosong.

## Dramanya
Pakai `!!` itu nekat. Kalau nilainya kosong, aplikasi jatuh di depan pengguna.

## PR buat kamu
Bikin list nilai ujian, lalu cetak hanya yang di atas 75 pakai `filter`.
