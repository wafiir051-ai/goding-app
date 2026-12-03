# Nuxt: Kakaknya Vue

Nuxt ngurusin routing dan render server biar Vue-mu gak repot.

## Kenalan dulu
```bash
npm create nuxt@latest halo
cd halo
npm run dev
```

## Omongan inti: halaman dan data
```vue
<script setup>
const { data } = await useFetch("https://dev.to/api/articles?per_page=3");
</script>

<template>
  <ul>
    <li v-for="artikel in data" :key="artikel.id">{{ artikel.title }}</li>
  </ul>
</template>
```

Taruh di folder `pages`, alamatnya otomatis jadi.

## Dramanya
File salah folder, halamannya gak diakui.

## PR buat kamu
Bikin halaman `/tentang`.
