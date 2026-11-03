import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ══════════════════════════════════════════════════════════════════════════════
// D360 MANPOWER Typography System
// Font: Inter — Superior tabular lining figures for financial dashboards.
//       Opens counters & tight metrics alignment make it the ideal choice
//       over Poppins for dense operational UIs.
// Scale follows the approved 8-Point spacing system.
// ══════════════════════════════════════════════════════════════════════════════

// ── Display (Hero Numerics — Today's Earnings, Net Revenue) ──────────────────
final d360Display = GoogleFonts.inter(
  fontWeight: FontWeight.w700,
  fontSize: 28,
  letterSpacing: -0.6,
  height: 1.2,
);

// ── Headings ──────────────────────────────────────────────────────────────────
final d360H1 = GoogleFonts.inter(
  fontWeight: FontWeight.w700,
  fontSize: 20,
  letterSpacing: -0.4,
  height: 1.3,
);

final d360H2 = GoogleFonts.inter(
  fontWeight: FontWeight.w600,
  fontSize: 16,
  letterSpacing: -0.2,
  height: 1.35,
);

final d360H3 = GoogleFonts.inter(
  fontWeight: FontWeight.w600,
  fontSize: 14,
  letterSpacing: 0,
  height: 1.4,
);

// ── Body ──────────────────────────────────────────────────────────────────────
final d360BodyLg = GoogleFonts.inter(
  fontWeight: FontWeight.w400,
  fontSize: 14,
  letterSpacing: 0,
  height: 1.5,
);

final d360Body = GoogleFonts.inter(
  fontWeight: FontWeight.w400,
  fontSize: 13,
  letterSpacing: 0,
  height: 1.46,
);

// ── Label ─────────────────────────────────────────────────────────────────────
final d360Label = GoogleFonts.inter(
  fontWeight: FontWeight.w500,
  fontSize: 12,
  letterSpacing: 0.1,
  height: 1.4,
);

final d360LabelSm = GoogleFonts.inter(
  fontWeight: FontWeight.w500,
  fontSize: 11,
  letterSpacing: 0.1,
  height: 1.4,
);

// ── Caption ───────────────────────────────────────────────────────────────────
final d360Caption = GoogleFonts.inter(
  fontWeight: FontWeight.w500,
  fontSize: 11,
  letterSpacing: 0.2,
  height: 1.36,
);

// ── Section Header (UPPERCASE OVERLINE) ──────────────────────────────────────
final d360SectionHeader = GoogleFonts.inter(
  fontWeight: FontWeight.w600,
  fontSize: 11,
  letterSpacing: 1.2,
  height: 1.4,
);

// ── Buttons ───────────────────────────────────────────────────────────────────
final d360ButtonLg = GoogleFonts.inter(
  fontWeight: FontWeight.w700,
  fontSize: 15,
  letterSpacing: 0.3,
);

final d360Button = GoogleFonts.inter(
  fontWeight: FontWeight.w700,
  fontSize: 14,
  letterSpacing: 0.2,
);

// ══════════════════════════════════════════════════════════════════════════════
// Legacy aliases — all existing code using these names continues to work.
// Migrated to Inter to match the new design system.
// ══════════════════════════════════════════════════════════════════════════════
final robotoLight   = GoogleFonts.inter(fontWeight: FontWeight.w300);
final robotoRegular = GoogleFonts.inter(fontWeight: FontWeight.w400);
final robotoMedium  = GoogleFonts.inter(fontWeight: FontWeight.w500);
final robotoBold    = GoogleFonts.inter(fontWeight: FontWeight.w700);

final headingLarge  = GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 24, letterSpacing: -0.5);
final headingMedium = GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 20, letterSpacing: -0.3);
final headingSmall  = GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 16, letterSpacing: -0.1);

// UC-Style (Urban Company) legacy names
final ucDisplayLg  = GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 24, letterSpacing: -0.5);
final ucHeadingMd  = GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 18, letterSpacing: -0.2);
final ucLabelSm    = GoogleFonts.inter(fontWeight: FontWeight.w400, fontSize: 13);
final ucCaption    = GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 11, letterSpacing: 0.1);

// ══════════════════════════════════════════════════════════════════════════════
// Shadow Tokens — Elevation system aligned to 8-Point grid.
// ══════════════════════════════════════════════════════════════════════════════

/// Level 1 — Default card surface.
const List<BoxShadow> cardShadow = [
  BoxShadow(color: Color(0x0F000000), blurRadius: 8, spreadRadius: 1, offset: Offset(0, 2)),
];

/// Level 1 — Lighter card on daylight canvas.
const List<BoxShadow> ucCardShadow = [
  BoxShadow(color: Color(0x0A000000), blurRadius: 12, spreadRadius: 0, offset: Offset(0, 4)),
];

/// Level 3 — Hero banners, Reports access card, Hero stats.
const List<BoxShadow> ucHeroShadow = [
  BoxShadow(color: Color(0x1A0052FF), blurRadius: 20, spreadRadius: 0, offset: Offset(0, 8)),
];

/// Search & input fields — floating above canvas.
const List<BoxShadow> searchBoxShadow = [
  BoxShadow(color: Color(0x0A000000), blurRadius: 8, spreadRadius: 1, offset: Offset(0, 3)),
];

/// Branded blue glow — selected categories, active navigation items.
const List<BoxShadow> blueShadow = [
  BoxShadow(color: Color(0x1A0052FF), blurRadius: 16, spreadRadius: 0, offset: Offset(0, 4)),
];

/// Positive green financial card glow — Earnings, Completed totals.
const List<BoxShadow> greenShadow = [
  BoxShadow(color: Color(0x1510B981), blurRadius: 12, spreadRadius: 0, offset: Offset(0, 4)),
];

/// Status card elevation (Amber/Pending states).
const List<BoxShadow> amberShadow = [
  BoxShadow(color: Color(0x15D97706), blurRadius: 12, spreadRadius: 0, offset: Offset(0, 4)),
];
