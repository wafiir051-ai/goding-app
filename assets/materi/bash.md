# Bash: Asisten Terminal

Capek ngerjain hal berulang? Suruh Bash.

## Kenalan dulu
```bash
nama="Waffir"
echo "Halo $nama"
```

Gak boleh ada spasi di kiri kanan tanda sama dengan.

## Omongan inti: perulangan file
```bash
for berkas in *.txt; do
  echo "Ketemu: $berkas"
done
```

## Dramanya
Nama file berspasi tanpa tanda kutip bisa terbelah dua. Apalagi kalau perintahnya `rm`.

## PR buat kamu
Bikin skrip yang membuat folder bernama tanggal hari ini.
