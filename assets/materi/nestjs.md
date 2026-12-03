# NestJS: Node yang Disiplin

Di NestJS semua punya kamar: module, controller, service.

## Kenalan dulu
```bash
npm install -g @nestjs/cli
nest new halo
```

## Omongan inti: controller
```typescript
import { Controller, Get } from "@nestjs/common";

@Controller("sapa")
export class SapaController {
  @Get()
  halo() {
    return { pesan: "Halo Waffir" };
  }
}
```

Daftarkan controller-nya di module, kalau tidak dia gak dikenal.

## Dramanya
Logika ditumpuk di controller. Pindahkan ke service.

## PR buat kamu
Bikin service yang menyediakan daftar nama.
