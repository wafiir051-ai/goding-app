# Rust: Satpam Paling Teliti

Rust cerewetnya minta ampun waktu kompilasi. Tapi begitu lolos, programnya aman dan kencang.

## Kenalan dulu
```bash
cargo new halo
cd halo
cargo run
```

```rust
fn main() {
    let nama = String::from("Waffir");
    println!("Halo {nama}");
}
```

## Omongan inti: kepemilikan
```rust
let rahasia = String::from("gosip");
let panjang = rahasia.len();
let pinjam = &rahasia;
println!("{pinjam} {panjang}");
```

Tiap data punya satu pemilik. Mau lihat saja? Pinjam pakai `&`.

## Dramanya
Serahkan data ke pemilik baru lalu pakai lagi yang lama: ditolak mentah-mentah.

## PR buat kamu
Bikin vector angka dan jumlahkan pakai `iter().sum()`.
