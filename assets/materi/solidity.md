# Solidity: Notaris Blockchain

Solidity nulis kontrak yang jalan di blockchain. Sekali dikirim, susah diralat.

## Kenalan dulu
Coba di Remix, editor di browser, pakai jaringan simulasi.

```solidity
pragma solidity ^0.8.0;

contract Halo {
    string public pesan = "Halo Waffir";
}
```

## Omongan inti: menyimpan data
```solidity
contract Hitung {
    uint public angka;

    function tambah() public {
        angka += 1;
    }
}
```

Mengubah data butuh biaya gas, sekadar membaca tidak.

## Dramanya
Salah logika bisa berujung uang melayang. Uji dulu di testnet.

## PR buat kamu
Tambahkan fungsi `kurang` yang menolak kalau angkanya sudah nol.
