import 'package:flutter/material.dart';

class VoduTheme {
  static const bg = Color(0xFF080A12);
  static const panel = Color(0xFF121624);
  static const panel2 = Color(0xFF1B2132);
  static const accent = Color(0xFF8B5CF6);
  static const accent2 = Color(0xFF22D3EE);
  static const muted = Color(0xFF9AA3B2);

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    colorScheme: const ColorScheme.dark(
      primary: accent, secondary: accent2, surface: panel,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: bg, elevation: 0, centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true, fillColor: panel2,
      hintStyle: const TextStyle(color: muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
