# Go: Si To The Point

Go orangnya gak suka basa-basi. Fiturnya sedikit, jalannya ngebut, dan jago ngerjain banyak hal sekaligus.

## Kenalan dulu
```go
package main

import "fmt"

func main() {
    nama := "Waffir"
    fmt.Println("Halo", nama)
}
```

Jalankan dengan `go run halo.go`.

## Omongan inti: goroutine
```go
pesan := make(chan string)
go func() { pesan <- "gosip terkirim" }()
fmt.Println(<-pesan)
```

`go` artinya "kerjain di belakang". `chan` itu pipa buat kirim kabar.

## Dramanya
Variabel dibikin tapi gak dipakai? Go menolak jalan. Galak soal kebersihan.

## PR buat kamu
Bikin fungsi yang mengembalikan luas persegi panjang.
