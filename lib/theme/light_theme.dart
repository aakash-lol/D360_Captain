import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/theme/custom_theme_colors.dart';
import 'package:d360captain/utils/d360_colors.dart';

ThemeData light = ThemeData(
  useMaterial3: true,
  fontFamily: GoogleFonts.inter().fontFamily,
  primaryColor: D360Colors.ucBlack,
  primaryColorLight: D360Colors.ucAccent,
  primaryColorDark: D360Colors.goldLightPressed,
  // ── P1.1: Daylight canvas (#F8FAFC) — the 80% neutral surface ──────────
  scaffoldBackgroundColor: D360Colors.backgroundGray,
  cardColor: Colors.white,
  shadowColor: Colors.transparent,
  canvasColor: D360Colors.backgroundGray,
  secondaryHeaderColor: D360Colors.textSecondaryLight,
  disabledColor: const Color(0xFF9CA3AF),
  brightness: Brightness.light,
  hintColor: D360Colors.textSecondaryLight,
  focusColor: const Color(0xFFF3F4F6),
  hoverColor: const Color(0xFFF9FAFB),
  dividerColor: D360Colors.dividerLight,
  cardTheme: CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.0),
      side: const BorderSide(color: D360Colors.dividerLight, width: 1.0),
    ),
    color: Colors.white,
  ),
  // ── P1.2: Input radius locked to 12px per D360 geometry token ─────────
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: D360Colors.dividerLight, width: 1.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: D360Colors.dividerLight, width: 1.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: D360Colors.blue600, width: 1.5),
    ),
    hintStyle: TextStyle(
      fontFamily: GoogleFonts.inter().fontFamily,
      color: D360Colors.textSecondaryLight,
      fontSize: 14,
    ),
  ),
  extensions: <ThemeExtension<CustomThemeColors>>[
    CustomThemeColors.light(),
  ],
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: D360Colors.ucBlack,
      textStyle: TextStyle(fontFamily: GoogleFonts.inter().fontFamily, fontWeight: FontWeight.w600),
    ),
  ),
  // ── P1.3: Full Inter textTheme — all Material widgets inherit Inter ─────
  textTheme: GoogleFonts.interTextTheme().apply(
    bodyColor: D360Colors.textPrimaryLight,
    displayColor: D360Colors.textPrimaryLight,
  ),
  colorScheme: const ColorScheme.light(
    primary: D360Colors.ucBlack,
    secondary: D360Colors.ucAccent,
    onSecondary: D360Colors.goldLightPressed,
    tertiary: Color(0xFF111827),
    onSecondaryContainer: D360Colors.success,
    error: D360Colors.error,
    onPrimary: Colors.white,
  ).copyWith(surface: Colors.white),
  timePickerTheme: const TimePickerThemeData(
    hourMinuteTextColor: Color(0xFF111827),
  ),
  datePickerTheme: const DatePickerThemeData(),
  dividerTheme: const DividerThemeData(thickness: 1.0, color: D360Colors.dividerLight),
);
