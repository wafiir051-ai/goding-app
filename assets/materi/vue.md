# Vue: Si Ramah Buat Pemula

Vue sopan banget sama pendatang baru. Bisa dipakai sedikit dulu, nambah pelan-pelan.

## Kenalan dulu
```bash
npm create vue@latest
```

## Omongan inti: ref
```vue
<script setup>
import { ref } from "vue";
const angka = ref(0);
</script>

<template>
  <button @click="angka++">Diklik {{ angka }}</button>
</template>
```

`ref` bikin nilainya dipantau. Berubah, layar ikut.

## Dramanya
Di dalam script wajib `angka.value`, di template tidak. Banyak yang ketuker.

## PR buat kamu
Bikin input nama yang langsung muncul di judul pakai `v-model`.
