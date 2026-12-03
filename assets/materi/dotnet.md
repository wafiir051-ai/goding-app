# .NET: Rumah Besar C#

Web, desktop, sampai game punya kamar di rumah .NET.

## Kenalan dulu
```bash
dotnet new web -n Halo
cd Halo
dotnet run
```

## Omongan inti: minimal API
```csharp
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/sapa/{nama}", (string nama) => $"Halo {nama}");

app.Run();
```

## Dramanya
Nama versinya sempat bikin bingung: Framework, Core, lalu cukup .NET.

## PR buat kamu
Tambahkan endpoint yang menjumlahkan dua angka.
