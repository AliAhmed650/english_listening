import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF10161A);
  static const surface = Color(0xFF161F24);
  static const card = Color(0xFF1C272C);
  static const primary = Color(0xFF1FB6A8); // تركواز زي شكل السماعة في الصورة
  static const primaryDark = Color(0xFF0E6B62);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF93A2A8);
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
