# C++: Si C yang Rajin Ngegym

C++ itu C yang ikut gym: ototnya nambah, ada class, template, dan pustaka standar yang tebal. Anak game doyan.

## Kenalan dulu
```cpp
#include <iostream>
#include <string>

int main() {
    std::string nama = "Waffir";
    std::cout << "Halo " << nama << "\n";
}
```

Kompilasi: `c++ -std=c++17 halo.cpp -o halo`.

## Omongan inti: vector
```cpp
std::vector<int> nilai = {80, 90, 75};
for (int n : nilai) {
    std::cout << n << "\n";
}
```

`vector` itu antrean yang bisa memanjang sendiri. Jangan lupa `#include <vector>`.

## Dramanya
Akses indeks di luar batas gak selalu langsung ketahuan, tahu-tahu hasilnya ngawur.

## PR buat kamu
Hitung rata-rata nilai dalam vector.
