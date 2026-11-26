import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'converter.dart';
import 'static_data.dart';

ThemeData buildLibraryTheme() {
  final ink = hexToColor(colorInk);
  final secondary = hexToColor(colorSecondary);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: hexToColor(colorCanvas),
    colorScheme: ColorScheme.light(
      primary: hexToColor(colorAccent),
      onPrimary: Colors.white,
      surface: hexToColor(colorSurface),
      onSurface: ink,
      secondary: secondary,
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: hexToColor(colorCanvas).withValues(alpha: 0.92),
      foregroundColor: ink,
      centerTitle: false,
      titleTextStyle: GoogleFonts.literata(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: ink,
        letterSpacing: -0.4,
      ),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.literata(
        fontSize: 34,
        fontWeight: FontWeight.w600,
        color: ink,
        letterSpacing: -0.6,
      ),
      headlineMedium: GoogleFonts.literata(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: ink,
        letterSpacing: -0.3,
      ),
      titleLarge: GoogleFonts.literata(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        height: 1.45,
        color: ink,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        height: 1.4,
        color: secondary,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: hexToColor(colorAccent),
      ),
    ),
    dividerColor: hexToColor(colorDivider),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
  );
}
