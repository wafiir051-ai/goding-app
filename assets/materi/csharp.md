# C#: Anak Asuh Microsoft

C# dibesarkan Microsoft, rapi dan sopan. Di tongkrongan pembuat game Unity, dia primadona.

## Kenalan dulu
```bash
dotnet new console -n Halo
cd Halo
dotnet run
```

```csharp
var nama = "Waffir";
Console.WriteLine($"Halo {nama}");
```

## Omongan inti: LINQ
```csharp
var nilai = new[] { 60, 80, 95 };
var lulus = nilai.Where(n => n >= 75);
Console.WriteLine(string.Join(", ", lulus));
```

LINQ itu cara nyuruh data: "yang lulus aja maju".

## Dramanya
Lupa titik koma masih jadi sumber keributan paling klasik.

## PR buat kamu
Urutkan daftar nama dari A ke Z pakai `OrderBy`.
