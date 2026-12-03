# Angular: Paket Komplit Aturan Jelas

Angular dari Google, lengkap dan tertib. Tim besar suka.

## Kenalan dulu
```bash
npm install -g @angular/cli
ng new halo
cd halo
ng serve
```

## Omongan inti: signal
```typescript
import { Component, signal } from "@angular/core";

@Component({
  selector: "app-hitung",
  template: `<button (click)="tambah()">Diklik {{ angka() }}</button>`,
})
export class Hitung {
  angka = signal(0);
  tambah() {
    this.angka.update((n) => n + 1);
  }
}
```

## Dramanya
Istilahnya banyak. Pegang dulu komponen, service, dan dependency injection.

## PR buat kamu
Tambahkan tombol reset.
