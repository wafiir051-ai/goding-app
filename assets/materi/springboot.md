# Spring Boot: Java Tanpa Ribet Setting

Dulu bikin server Java banyak urusannya. Spring Boot merapikan.

## Kenalan dulu
Buat proyek di start.spring.io, pilih dependensi Spring Web.

## Omongan inti: REST controller
```java
@RestController
public class SapaController {
    @GetMapping("/sapa")
    public String sapa() {
        return "Halo Waffir";
    }
}
```

Jalankan dengan `./mvnw spring-boot:run`.

## Dramanya
Anotasi bertebaran. Pahami dependency injection biar gak bingung siapa yang kerja.

## PR buat kamu
Terima nama lewat `@RequestParam`.
