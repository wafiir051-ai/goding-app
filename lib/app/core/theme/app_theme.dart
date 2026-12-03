import 'package:flutter/material.dart';

class AppTheme {
  static const blue = Color(0xFF2B59E0);
  static const cyan = Color(0xFF3FC1E6);
  static const gradient = LinearGradient(colors: [blue, cyan]);

  static ThemeData get light => _build(Brightness.light, const Color(0xFFF6F8FC), Colors.white);

  static ThemeData get dark => _build(Brightness.dark, const Color(0xFF08090C), const Color(0xFF12151C));

  static ThemeData _build(Brightness brightness, Color background, Color surface) {
    final scheme = ColorScheme.fromSeed(
      seedColor: blue,
      brightness: brightness,
    ).copyWith(surface: background);
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(backgroundColor: background, scrolledUnderElevation: 0),
      cardTheme: CardThemeData(
        color: surface,
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: cyan.withValues(alpha: 0.18)),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide(color: cyan.withValues(alpha: 0.4)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: cyan),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}
