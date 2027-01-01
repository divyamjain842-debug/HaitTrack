// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clean light theme and shared visual tokens for HabitTrack.
abstract final class AppTheme {
  static const Color primaryGreen = Color(0xFF1B5E20);
  static const Color primaryGreenLight = Color(0xFF2E7D32);
  static const Color accentIndigo = Color(0xFF3949AB);
  static const Color surfaceBg = Color(0xFFF6F8F7);
  static const Color cardBg = Colors.white;
  static const Color borderSubtle = Color(0xFFE2E8E4);
  static const Color textPrimary = Color(0xFF14211A);
  static const Color textSecondary = Color(0xFF5A6B61);
  static const Color warningAmber = Color(0xFFE68A00);
  static const Color errorRed = Color(0xFFC62828);

  static const List<String> categories = [
    'Health',
    'Fitness',
    'Education',
    'Productivity',
    'Personal Development',
    'Lifestyle',
    'Other',
  ];

  static const List<String> habitColorHexes = [
    '#1B5E20',
    '#2E7D32',
    '#3949AB',
    '#00796B',
    '#5E35B1',
    '#D84315',
    '#0277BD',
    '#6D4C41',
  ];

  static const Map<String, IconData> habitIcons = {
    'check_circle': Icons.check_circle_outline_rounded,
    'directions_run': Icons.directions_run_rounded,
    'water_drop': Icons.water_drop_outlined,
    'menu_book': Icons.menu_book_rounded,
    'self_improvement': Icons.self_improvement_rounded,
    'work': Icons.work_outline_rounded,
    'bedtime': Icons.bedtime_outlined,
    'fitness_center': Icons.fitness_center_rounded,
    'code': Icons.code_rounded,
    'spa': Icons.spa_outlined,
  };

  static Color parseHex(String hex) {
    final cleaned = hex.replaceFirst('#', '');
    if (cleaned.length != 6) return primaryGreen;
    return Color(int.parse('FF$cleaned', radix: 16));
  }

  static IconData iconFor(String key) =>
      habitIcons[key] ?? Icons.check_circle_outline_rounded;

  static ThemeData buildLightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        secondary: accentIndigo,
        surface: cardBg,
        error: errorRed,
      ),
      scaffoldBackgroundColor: surfaceBg,
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceBg,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryGreen, width: 1.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryGreen,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: borderSubtle),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primaryGreen.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? primaryGreen : textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? primaryGreen : textSecondary,
            size: 24,
          );
        }),
      ),
    );
  }
}
