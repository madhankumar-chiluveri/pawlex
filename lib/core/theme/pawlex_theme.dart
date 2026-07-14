import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pawlex_colors.dart';

class PawlexTheme {
  // Spacing (4px base)
  static const double space0 = 0.0;
  static const double space1 = 4.0;
  static const double space2 = 8.0;
  static const double space3 = 12.0;
  static const double space4 = 16.0;
  static const double space5 = 20.0;
  static const double space6 = 24.0;
  static const double space7 = 32.0;
  static const double space8 = 40.0;
  static const double space9 = 48.0;
  static const double space10 = 64.0;

  // Radii
  static const double radiusXS = 6.0;
  static const double radiusSM = 10.0;
  static const double radiusMD = 14.0;
  static const double radiusLG = 18.0;
  static const double radiusXL = 24.0;
  static const double radius2XL = 32.0;

  // Soft warm shadows
  static List<BoxShadow> get shadowXS => [
        const BoxShadow(
          color: Color(0x0A382A1C),
          offset: Offset(0, 1),
          blurRadius: 2,
        ),
        const BoxShadow(
          color: Color(0x05382A1C),
          offset: Offset(0, 0),
          blurRadius: 0.5,
        ),
      ];

  static List<BoxShadow> get shadowSM => [
        const BoxShadow(
          color: Color(0x11382A1C),
          offset: Offset(0, 3),
          blurRadius: 8,
          spreadRadius: -2,
        ),
        const BoxShadow(
          color: Color(0x0A382A1C),
          offset: Offset(0, 1),
          blurRadius: 3,
        ),
      ];

  static List<BoxShadow> get shadowMD => [
        const BoxShadow(
          color: Color(0x20382A1C),
          offset: Offset(0, 12),
          blurRadius: 24,
          spreadRadius: -8,
        ),
        const BoxShadow(
          color: Color(0x10382A1C),
          offset: Offset(0, 3),
          blurRadius: 8,
          spreadRadius: -3,
        ),
      ];

  static List<BoxShadow> get shadowLG => [
        const BoxShadow(
          color: Color(0x2E382A1C),
          offset: Offset(0, 22),
          blurRadius: 42,
          spreadRadius: -12,
        ),
        const BoxShadow(
          color: Color(0x1A382A1C),
          offset: Offset(0, 8),
          blurRadius: 16,
          spreadRadius: -8,
        ),
      ];

  // Font setup using Google Fonts
  static TextStyle get displayFont => GoogleFonts.nunito();
  static TextStyle get sansFont => GoogleFonts.nunitoSans();
  static TextStyle get monoFont => GoogleFonts.jetBrainsMono();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: PawlexColors.bgApp,
      primaryColor: PawlexColors.brand,
      dividerColor: PawlexColors.divider,
      popupMenuTheme: PopupMenuThemeData(
        color: PawlexColors.bgSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLG),
          side: const BorderSide(color: PawlexColors.border, width: 1.5),
        ),
        elevation: 6,
      ),
      colorScheme: const ColorScheme.light(
        primary: PawlexColors.brand,
        secondary: PawlexColors.accent,
        background: PawlexColors.bgApp,
        surface: PawlexColors.bgSurface,
        onPrimary: PawlexColors.textOnBrand,
        onSecondary: PawlexColors.textOnAccent,
        onBackground: PawlexColors.text,
        onSurface: PawlexColors.text,
        error: PawlexColors.danger500,
      ),
      textTheme: TextTheme(
        // display-lg (40px)
        displayLarge: displayFont.copyWith(
          fontSize: 40.0,
          height: 44.0 / 40.0,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.02,
          color: PawlexColors.textStrong,
        ),
        // display (32px)
        displayMedium: displayFont.copyWith(
          fontSize: 32.0,
          height: 38.0 / 32.0,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.02,
          color: PawlexColors.textStrong,
        ),
        // h1 (28px)
        headlineLarge: displayFont.copyWith(
          fontSize: 28.0,
          height: 34.0 / 28.0,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.015,
          color: PawlexColors.textStrong,
        ),
        // h2 (24px)
        headlineMedium: displayFont.copyWith(
          fontSize: 24.0,
          height: 30.0 / 24.0,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.01,
          color: PawlexColors.textStrong,
        ),
        // h3 (20px)
        headlineSmall: displayFont.copyWith(
          fontSize: 20.0,
          height: 26.0 / 20.0,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.005,
          color: PawlexColors.textStrong,
        ),
        // h4 / body-large bold (18px)
        titleLarge: displayFont.copyWith(
          fontSize: 18.0,
          height: 24.0 / 18.0,
          fontWeight: FontWeight.w800,
          color: PawlexColors.textStrong,
        ),
        // body-lg (17px)
        bodyLarge: sansFont.copyWith(
          fontSize: 17.0,
          height: 26.0 / 17.0,
          fontWeight: FontWeight.w400,
          color: PawlexColors.text,
        ),
        // body (15px)
        bodyMedium: sansFont.copyWith(
          fontSize: 15.0,
          height: 22.0 / 15.0,
          fontWeight: FontWeight.w400,
          color: PawlexColors.text,
        ),
        // body-sm (13px)
        bodySmall: sansFont.copyWith(
          fontSize: 13.0,
          height: 18.0 / 13.0,
          fontWeight: FontWeight.w500,
          color: PawlexColors.textSecondary,
        ),
        // label / caption (12px)
        labelLarge: sansFont.copyWith(
          fontSize: 12.0,
          height: 16.0 / 12.0,
          fontWeight: FontWeight.w700,
          color: PawlexColors.textMuted,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PawlexColors.bgSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(color: PawlexColors.border, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(color: PawlexColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(color: PawlexColors.brand, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(color: PawlexColors.danger500, width: 1.5),
        ),
        hintStyle: sansFont.copyWith(
          fontSize: 15.0,
          color: PawlexColors.textMuted,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: sansFont.copyWith(
          fontSize: 15.0,
          color: PawlexColors.textSecondary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: PawlexColors.brand,
          foregroundColor: PawlexColors.textOnBrand,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius2XL), // Pill button
          ),
          textStyle: displayFont.copyWith(
            fontSize: 16.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: PawlexColors.brandText,
          side: const BorderSide(color: PawlexColors.borderStrong, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius2XL),
          ),
          textStyle: displayFont.copyWith(
            fontSize: 16.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  // Eyebrow label typography helpers
  static TextStyle get eyebrowLabel => sansFont.copyWith(
        fontSize: 12.0,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.06,
        color: PawlexColors.textMuted,
      );

  // Tabular numeric font style
  static TextStyle get monoLabel => monoFont.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}
