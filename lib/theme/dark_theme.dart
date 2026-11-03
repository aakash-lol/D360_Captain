import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/theme/custom_theme_colors.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// Dark theme — Urban Company inspired deep-dark canvas.
ThemeData dark = ThemeData(
  useMaterial3: true,
  fontFamily: GoogleFonts.poppins().fontFamily,
  primaryColor: Colors.white,
  primaryColorLight: D360Colors.ucGreen,
  primaryColorDark: const Color(0xFF8E8E93),
  scaffoldBackgroundColor: D360Colors.blackBase,
  cardColor: D360Colors.darkCard,
  shadowColor: Colors.transparent,
  canvasColor: D360Colors.darkCard,
  secondaryHeaderColor: D360Colors.textSecondaryDark,
  disabledColor: const Color(0xFF48484A),
  brightness: Brightness.dark,
  hintColor: D360Colors.textSecondaryDark,
  focusColor: D360Colors.darkSurfaceVariant,
  hoverColor: D360Colors.darkSurfaceVariant,
  dividerColor: D360Colors.dividerDark,
  cardTheme: CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
      side: const BorderSide(color: D360Colors.dividerDark, width: 1.0),
    ),
    color: D360Colors.darkCard,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: D360Colors.darkSurfaceVariant,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: D360Colors.dividerDark, width: 1.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: D360Colors.dividerDark, width: 1.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: Colors.white, width: 1.5),
    ),
    hintStyle: TextStyle(color: D360Colors.textSecondaryDark),
  ),
  extensions: <ThemeExtension<CustomThemeColors>>[
    CustomThemeColors.dark(),
  ],
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
      textStyle: TextStyle(
          fontFamily: GoogleFonts.poppins().fontFamily,
          fontWeight: FontWeight.w600),
    ),
  ),
  colorScheme: const ColorScheme.dark(
    primary: Colors.white,
    secondary: D360Colors.ucGreen,
    onSecondary: D360Colors.ucBlack,
    tertiary: Color(0xFFF5F5F7),
    onSecondaryContainer: D360Colors.success,
    error: D360Colors.error,
    onPrimary: D360Colors.ucBlack,
    surface: D360Colors.blackBase,
  ).copyWith(surface: D360Colors.blackBase),
  timePickerTheme: const TimePickerThemeData(
    hourMinuteTextColor: Color(0xFFF5F5F7),
  ),
  datePickerTheme: const DatePickerThemeData(),
  dividerTheme:
      const DividerThemeData(thickness: 1.0, color: D360Colors.dividerDark),
  textTheme: TextTheme(
    bodyLarge: TextStyle(
        color: D360Colors.textPrimaryDark,
        fontFamily: GoogleFonts.poppins().fontFamily),
    bodyMedium: TextStyle(
        color: D360Colors.textSecondaryDark,
        fontFamily: GoogleFonts.poppins().fontFamily),
    bodySmall: TextStyle(
        color: D360Colors.textSecondaryDark,
        fontFamily: GoogleFonts.poppins().fontFamily),
  ),
);
