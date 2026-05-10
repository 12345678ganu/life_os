import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _seed = Color(0xFF1E847F);
  static const _surface = Color(0xFFF5F2EA);
  static const _ink = Color(0xFF1F2A2E);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.light,
      primary: _seed,
      secondary: const Color(0xFFEF8F5A),
      surface: _surface,
    ),
    scaffoldBackgroundColor: _surface,
    textTheme: GoogleFonts.dmSansTextTheme().apply(
      bodyColor: _ink,
      displayColor: _ink,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: _ink,
      titleTextStyle: GoogleFonts.spaceGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: _ink,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      side: BorderSide.none,
      labelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white.withValues(alpha: 0.95),
      height: 78,
      indicatorColor: _seed.withValues(alpha: 0.16),
      labelTextStyle: WidgetStatePropertyAll(
        GoogleFonts.dmSans(fontWeight: FontWeight.w700, fontSize: 12),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 24,
          color: states.contains(WidgetState.selected)
              ? _seed
              : _ink.withValues(alpha: 0.60),
        ),
      ),
    ),
  );
}
