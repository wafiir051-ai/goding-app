# React: Tukang Potong Tampilan

React hobinya motong halaman jadi komponen kecil. Data berubah, tampilan ikut berubah.

## Kenalan dulu
```bash
npm create vite@latest halo -- --template react
cd halo
npm install
npm run dev
```

## Omongan inti: state
```jsx
import { useState } from "react";

export default function Hitung() {
  const [angka, setAngka] = useState(0);
  return <button onClick={() => setAngka(angka + 1)}>Diklik {angka}</button>;
}
```

State itu ingatan komponen. Ubah lewat `setAngka`, jangan langsung.

## Dramanya
`useEffect` tanpa daftar dependensi yang benar bisa muter terus.

## PR buat kamu
Bikin daftar belanja yang bisa ditambah lewat input.
