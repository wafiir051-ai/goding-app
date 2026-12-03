# Haskell: Si Filsuf

Haskell hobinya mikir dalam. Fungsinya murni: dikasih bahan sama, hasilnya selalu sama.

## Kenalan dulu
```haskell
main :: IO ()
main = putStrLn "Halo, Waffir"
```

## Omongan inti: fungsi dan tipe
```haskell
kuadrat :: Int -> Int
kuadrat x = x * x

contoh = map kuadrat [1, 2, 3]
```

Baris pertama itu perjanjian: masuk angka, keluar angka.

## Dramanya
Campur urusan cetak dengan hitungan murni, compiler langsung protes.

## PR buat kamu
Bikin fungsi yang menggandakan semua isi list.
