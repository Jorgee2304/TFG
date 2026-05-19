import 'package:flutter/material.dart';

class AppTheme {
  //Colores que usaremos en la app
  static const Color primaryCharcoal = Color(0xFF1A1C1E);
  static const Color safetyOrange = Color(0xFFFE6B00);
  static const Color surfaceGray = Color(0xFFF9F9FF);
  static const Color outlineGray = Color(0xFF75777A);

  static ThemeData get lightTheme{
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
      seedColor: safetyOrange,
      primary: primaryCharcoal,
      secondary: safetyOrange,
      surface: surfaceGray,
      ),
      fontFamily: "Inter",
      textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: primaryCharcoal),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: outlineGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: safetyOrange, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: safetyOrange,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

