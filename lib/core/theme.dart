// Why: Using package:material_ui avoids the deprecated package:flutter/material.dart
// import in this Flutter SDK version while providing full Material 3 widgets.
import 'package:material_ui/material_ui.dart';

// Why: AppTheme centralizes all colors, typography, and component styles so the
// entire Queen shopping app maintains one cohesive visual identity.
class AppTheme {
  // Why: Brand palette colors for primary actions, accents, and soft surfaces.
  static const Color primaryColor = Color(0xFFFF4F9A);
  static const Color secondaryColor = Color(0xFFF08FC0);
  static const Color backgroundColor = Color(0xFFFFF5F8);
  static const Color surfaceColor = Colors.white;
  static const Color textDark = Color(0xFF2B2028);
  static const Color textMuted = Color(0xFF7A6873);

  // Why: Light Material 3 theme configured with the bundled Poppins font.
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',

    // Why: Seed-based ColorScheme keeps derived surface/tint shades harmonious.
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: secondaryColor,
      surface: surfaceColor,
    ),

    scaffoldBackgroundColor: backgroundColor,

    // Why: Unified AppBar style across customer and admin screens.
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    // Why: Rounded white cards create clean separation on the soft pink background.
    cardTheme: CardThemeData(
      color: surfaceColor,
      elevation: 2,
      shadowColor: primaryColor.withValues(alpha: 0.12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),

    // Why: Consistent rounded inputs improve form readability and touch comfort.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: secondaryColor.withValues(alpha: 0.5)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: secondaryColor.withValues(alpha: 0.5)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
    ),

    // Why: Standard primary button styling removes duplicated button code per screen.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Why: Subtle pink chips make selected filters immediately visible.
    chipTheme: ChipThemeData(
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      labelStyle: const TextStyle(fontFamily: 'Poppins', fontSize: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      side: BorderSide(color: secondaryColor.withValues(alpha: 0.45)),
    ),
  );
}
