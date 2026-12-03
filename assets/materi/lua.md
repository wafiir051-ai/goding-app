# Lua: Kecil-Kecil Cabe Rawit

Lua mungil, tapi sering nyelip di dalam game buat ngatur skripnya.

## Kenalan dulu
```lua
local nama = "Waffir"
print("Halo " .. nama)
```

Dua titik `..` buat nyambung tulisan.

## Omongan inti: table
```lua
local tas = { "pedang", "perisai" }
for i, barang in ipairs(tas) do
  print(i, barang)
end
```

Table itu tas serbaguna: bisa daftar, bisa kamus.

## Dramanya
Lupa tulis `local`, variabelnya keluyuran jadi global.

## PR buat kamu
Bikin table pemain berisi nama dan skor, lalu cetak.
