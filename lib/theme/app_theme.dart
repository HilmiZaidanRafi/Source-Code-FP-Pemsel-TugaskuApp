import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Semua warna & style utama TugasKu ada di sini supaya konsisten
/// dengan desain: dominan ungu/indigo dengan aksen merah/kuning/hijau/biru
/// untuk badge kategori tugas.
class AppColors {
  static const Color primary = Color(0xFF6C63FF); // ungu utama
  static const Color primaryDark = Color(0xFF4B44C9);
  static const Color background = Color(0xFFF6F6FB);
  static const Color card = Colors.white;
  static const Color textDark = Color(0xFF1E1E2D);
  static const Color textGrey = Color(0xFF8A8A9E);

  // Badge kategori tugas (sesuai warna label di desain)
  static const Color badgeRed = Color(0xFFFF6B6B); // urgent/keamanan
  static const Color badgeYellow = Color(0xFFFFC24B); // progress
  static const Color badgeGreen = Color(0xFF4CD07D); // selesai
  static const Color badgeBlue = Color(0xFF4C9AFF); // info
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        background: AppColors.background,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          color: AppColors.textDark,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: AppColors.textDark),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4E4EF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4E4EF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
