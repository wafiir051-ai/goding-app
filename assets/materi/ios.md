# iOS: Komplek Eksklusif Apple

Masuknya lewat Swift, SwiftUI, dan Xcode di Mac.

## Kenalan dulu
Buka Xcode, buat proyek App, pilih SwiftUI.

## Omongan inti: view dan state
```swift
struct ContentView: View {
    @State private var angka = 0

    var body: some View {
        Button("Diklik \(angka)") {
            angka += 1
        }
    }
}
```

`@State` itu ingatan tampilan.

## Dramanya
Sebelum masuk App Store diperiksa dulu. Ditolak sekali itu biasa.

## PR buat kamu
Bikin daftar tiga nama pakai `List`.
