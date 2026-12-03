# Android: Pasar Paling Ramai

HP-nya macam-macam, penggunanya banyak. Sekarang resepnya Kotlin dan Jetpack Compose.

## Kenalan dulu
Pasang Android Studio, pilih proyek Empty Activity.

## Omongan inti: composable
```kotlin
@Composable
fun Sapaan() {
    var angka by remember { mutableStateOf(0) }
    Button(onClick = { angka++ }) {
        Text("Diklik $angka")
    }
}
```

`remember` bikin angkanya gak lupa tiap digambar ulang.

## Dramanya
Cantik di satu HP, kepotong di HP lain. Uji beberapa ukuran.

## PR buat kamu
Tambahkan teks sapaan di atas tombol dengan `Column`.
