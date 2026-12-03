# React Native: React yang Merantau ke HP

React pindah ke HP, namanya React Native. Tulisannya JavaScript, hasilnya aplikasi mobile.

## Kenalan dulu
```bash
npx create-expo-app@latest halo
cd halo
npx expo start
```

## Omongan inti: View dan Text
```jsx
import { View, Text, Pressable } from "react-native";

export default function Halo() {
  return (
    <View>
      <Text>Halo Waffir</Text>
      <Pressable onPress={() => alert("Hai")}>
        <Text>Pencet</Text>
      </Pressable>
    </View>
  );
}
```

Gak ada `div`. Di sini adanya `View` dan `Text`.

## Dramanya
Aman di Android, geser di iPhone. Tes dua-duanya.

## PR buat kamu
Bikin kartu nama digital sederhana.
