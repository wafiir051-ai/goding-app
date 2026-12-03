# Svelte: Enteng di Akhir

Svelte kerja keras waktu build, jadi hasil akhirnya ringan.

## Kenalan dulu
```bash
npx sv create halo
cd halo
npm run dev
```

## Omongan inti: state
```svelte
<script>
  let angka = $state(0);
</script>

<button onclick={() => angka++}>Diklik {angka}</button>
```

Singkat banget, kan? Itu yang bikin penggemarnya setia.

## Dramanya
Kebiasaan dari React suka kebawa, padahal di sini gak perlu.

## PR buat kamu
Tampilkan "ramai!" kalau angkanya lebih dari 5 pakai blok `if`.
