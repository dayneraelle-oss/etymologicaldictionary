import 'package:flutter/material.dart';

class AncientTheme {
  static const Color parchment = Color(0xFFF5E6D3);
  static const Color parchmentDark = Color(0xFFE8D5C4);
  static const Color parchmentLight = Color(0xFFFAF3EB);
  static const Color agedGold = Color(0xFFB8860B);
  static const Color darkBrown = Color(0xFF4A3728);
  static const Color inkBrown = Color(0xFF2C1810);
  static const Color fadedInk = Color(0xFF5C4033);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: agedGold,
        brightness: Brightness.light,
        surface: parchment,
        onSurface: inkBrown,
        primary: darkBrown,
        onPrimary: parchment,
        secondary: agedGold,
        onSecondary: inkBrown,
        tertiary: fadedInk,
      ),
      scaffoldBackgroundColor: parchment,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBrown,
        foregroundColor: parchment,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: parchmentLight,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: parchmentDark, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: parchmentLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: parchmentDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: parchmentDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: agedGold, width: 2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: parchmentLight,
        selectedColor: agedGold,
        labelStyle: const TextStyle(color: inkBrown),
        side: const BorderSide(color: parchmentDark),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: darkBrown,
        foregroundColor: parchment,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: darkBrown,
        contentTextStyle: TextStyle(color: parchment),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: inkBrown, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(color: inkBrown, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(color: inkBrown, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: inkBrown, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: inkBrown, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: inkBrown, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: fadedInk),
        bodyMedium: TextStyle(color: fadedInk),
        bodySmall: TextStyle(color: fadedInk),
      ),
    );
  }
}

Widget buildParchmentBackground({required Widget child}) {
  final colors = [
    AncientTheme.parchmentLight,
    AncientTheme.parchment,
    AncientTheme.parchmentDark
  ];
  return Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ),
    ),
    child: child,
  );
}
