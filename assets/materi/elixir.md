# Elixir: Penjaga Ribuan Obrolan

Elixir sanggup ngurus ribuan percakapan barengan tanpa panik.

## Kenalan dulu
```elixir
nama = "Waffir"
IO.puts("Halo #{nama}")
```

## Omongan inti: pipa
```elixir
[1, 2, 3, 4]
|> Enum.map(&(&1 * 2))
|> Enum.sum()
|> IO.puts()
```

Tanda `|>` itu estafet gosip: hasil dari satu orang diteruskan ke berikutnya.

## Dramanya
Datanya gak bisa diubah di tempat. Yang ada, bikin versi baru.

## PR buat kamu
Saring angka ganjil dengan `Enum.filter`.
