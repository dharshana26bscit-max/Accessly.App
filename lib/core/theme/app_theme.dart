import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Modern Blue & White Palette
  static const Color primaryBlue = Color(0xFF1565C0);
  static const Color royalBlue = Color(0xFF1E88E5);
  static const Color deepNavy = Color(0xFF0D2B52);
  static const Color skyTint = Color(0xFFEAF3FF);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color softSurface = Color(0xFFF5F8FD);
  static const Color subtleBorder = Color(0xFFD6E4F7);
  static const Color mutedText = Color(0xFF5A6B82);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.light,
      primary: primaryBlue,
      onPrimary: pureWhite,
      secondary: royalBlue,
      onSecondary: pureWhite,
      surface: pureWhite,
      onSurface: deepNavy,
      surfaceContainerLowest: pureWhite,
      surfaceContainerLow: softSurface,
      surfaceContainer: skyTint,
      outlineVariant: subtleBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: softSurface,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: pureWhite,
        foregroundColor: deepNavy,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: pureWhite,
        titleTextStyle: TextStyle(
          color: deepNavy,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
      cardTheme: CardThemeData(
        color: pureWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: subtleBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: pureWhite,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: pureWhite,
        indicatorColor: skyTint,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: primaryBlue,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            );
          }
          return const TextStyle(
            color: mutedText,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryBlue, size: 24);
          }
          return const IconThemeData(color: mutedText, size: 24);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryBlue,
      brightness: Brightness.dark,
      primary: royalBlue,
      onPrimary: pureWhite,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
