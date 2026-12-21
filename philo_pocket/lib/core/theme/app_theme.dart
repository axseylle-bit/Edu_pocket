import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final baseOutfit = GoogleFonts.outfitTextTheme();
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.surfaceLight,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
      ),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: baseOutfit.copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textDark),
        displayMedium: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textDark),
        headlineSmall: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textDark),
        titleLarge: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textDark),
        titleMedium: GoogleFonts.outfit(
            fontWeight: FontWeight.w600, color: AppColors.textDark),
        bodyLarge: GoogleFonts.outfit(color: AppColors.textDark),
        bodyMedium: GoogleFonts.outfit(color: AppColors.textDark),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: AppColors.textDark,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 3,
        shadowColor: AppColors.textDark.withValues(alpha: 0.06),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final baseOutfit = GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme);
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        surface: AppColors.surfaceDark,
        primary: const Color(0xFF34D399),
        onPrimary: AppColors.textDark,
        secondary: AppColors.secondary,
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,
      textTheme: baseOutfit.copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textLight),
        displayMedium: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textLight),
        headlineSmall: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textLight),
        titleLarge: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold, color: AppColors.textLight),
        titleMedium: GoogleFonts.outfit(
            fontWeight: FontWeight.w600, color: AppColors.textLight),
        bodyLarge: GoogleFonts.outfit(color: AppColors.textLight),
        bodyMedium: GoogleFonts.outfit(color: AppColors.textLight),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textLight),
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: AppColors.textLight,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceDark,
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
              color: AppColors.secondary.withValues(alpha: 0.16), width: 1),
        ),
      ),
    );
  }
}
