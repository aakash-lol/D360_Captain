import 'package:flutter/material.dart';

/// ══════════════════════════════════════════════════════════════════════════════
/// D360 MANPOWER Design System — Approved Color Architecture
/// ══════════════════════════════════════════════════════════════════════════════
/// Brand Personality: Executive Operational Partner
/// Philosophy:
///   • 80%  Canvas  — Off-white daylight surface (#F8FAFC) + pure white cards
///   • 15%  Blue    — Multi-shade hierarchy guiding attention, not drowning it
///   •  5%  Signals — Precise semantic colors (green/amber/red) for status
///
/// Design Principle: Blue guides attention. It does not dominate every screen.
/// ══════════════════════════════════════════════════════════════════════════════
class D360Colors {
  D360Colors._();

  // ── Brand Identity Blue ───────────────────────────────────────────────────
  /// D360 MANPOWER Logo Blue — Reserved for:
  ///   • Active bottom navigation tab
  ///   • Selected category card border
  ///   • Primary action button background
  ///   • Hero banner gradient start
  static const Color brandBlue = Color(0xFF0052FF);

  // Aliases for backward compatibility
  static const Color ucAccent     = brandBlue;
  static const Color ucBlue       = brandBlue;
  static const Color ucAccentBlue = brandBlue;

  // ── 10-Shade Blue Palette ─────────────────────────────────────────────────
  /// blue50  — Selected card background tint, chip fill, icon badge bg
  static const Color blue50  = Color(0xFFEFF6FF);
  /// blue100 — Active chip border, selected state border accent
  static const Color blue100 = Color(0xFFDBEAFE);
  /// blue200 — Unselected chip border, input focus ring
  static const Color blue200 = Color(0xFFBFDBFE);
  /// blue300 — Inactive toggle state, chart secondary line
  static const Color blue300 = Color(0xFF93C5FD);
  /// blue400 — Progress bar fill, chart area tint
  static const Color blue400 = Color(0xFF60A5FA);
  /// blue500 — Section heading accent icon, KPI icon
  static const Color blue500 = Color(0xFF3B82F6);
  /// blue600 — PRIMARY CTA background (main action buttons)
  static const Color blue600 = Color(0xFF2563EB);
  /// blue700 — Button pressed state
  static const Color blue700 = Color(0xFF1D4ED8);
  /// blue800 — Hero gradient end, strong emphasis headings
  static const Color blue800 = Color(0xFF1E40AF);
  /// blue900 — Darkest — footer text on blue cards, darkest accent
  static const Color blue900 = Color(0xFF1E3A8A);

  // ── Daylight Canvas Neutrals (Light Theme) ────────────────────────────────
  /// App background canvas — 80% of all visible surfaces
  static const Color backgroundGray  = Color(0xFFF8FAFC);
  static const Color backgroundWhite = Color(0xFFF8FAFC);
  /// Primary floating card / modal background
  static const Color cardWhite       = Color(0xFFFFFFFF);
  /// Elevated surface (input fields, search bars, secondary cards)
  static const Color surfaceElevated = Color(0xFFF1F5F9);
  static const Color surfaceWhite    = Color(0xFFF1F5F9);
  static const Color white           = Color(0xFFFFFFFF);
  static const Color offWhite        = Color(0xFFFCFCFD);

  // ── Neutral Ink Scale ─────────────────────────────────────────────────────
  /// Primary titles, amounts, headings — high contrast on daylight canvas
  static const Color textPrimaryLight   = Color(0xFF0F172A);
  /// Secondary descriptions, captions, helper text
  static const Color textSecondaryLight = Color(0xFF64748B);
  /// Card borders, section dividers
  static const Color cardBorder         = Color(0xFFE2E8F0);
  static const Color lightGray          = Color(0xFFE2E8F0);
  static const Color borderGray         = Color(0xFFE2E8F0);
  static const Color dividerLight       = Color(0xFFE2E8F0);
  /// Placeholder text, disabled icons
  static const Color mediumGray         = Color(0xFF94A3B8);
  /// Secondary text / annotation
  static const Color darkGray           = Color(0xFF475569);
  /// Section separator (between list groups)
  static const Color dividerGray        = Color(0xFFF1F5F9);

  // ── Legacy Alias Neutrals ─────────────────────────────────────────────────
  static const Color ucBlack          = Color(0xFF0F172A);
  static const Color primaryNavy      = Color(0xFF0F172A);
  static const Color primaryNavyLight = Color(0xFF1E293B);
  static const Color ucAccentSoft     = blue50;
  static const Color goldLight        = ucBlack;
  static const Color goldLightPressed = primaryNavyLight;
  static const Color champagne        = backgroundGray;
  static const Color creamBase        = white;
  static const Color backgroundGray2  = surfaceElevated;

  // ── Dedicated Dark Theme Surfaces (Midnight Slate Architecture) ────────────
  /// Deep midnight slate background canvas
  static const Color blackBase           = Color(0xFF0B0F19);
  /// Slate 900 primary card surface
  static const Color darkCard            = Color(0xFF111827);
  /// Slate 800 elevated inputs, chips, sub-cards
  static const Color darkSurfaceVariant  = Color(0xFF1F2937);
  static const Color darkElevated        = Color(0xFF1F2937);
  /// Slate 700 subtle card & divider borders
  static const Color cardBorderDark      = Color(0xFF374151);
  static const Color dividerDark         = Color(0xFF374151);
  /// High-contrast crisp white titles
  static const Color textPrimaryDark     = Color(0xFFF9FAFB);
  /// Muted slate gray secondary text
  static const Color textSecondaryDark   = Color(0xFF9CA3AF);
  /// Legacy aliases
  static const Color goldDark            = Color(0xFFF9FAFB);
  static const Color goldHighlight       = Color(0xFF1F2937);
  static const Color goldPressed         = Color(0xFF374151);

  // ── Semantic / Status Colors ──────────────────────────────────────────────
  /// Error — Cancellations, negative trends
  static const Color error   = Color(0xFFDC2626);
  /// Success — Completed bookings, positive revenue
  static const Color success = Color(0xFF10B981);
  static const Color ucGreen = Color(0xFF10B981);
  /// Warning — Pending actions, ongoing alerts
  static const Color warning = Color(0xFFD97706);
  /// Info — general information banners
  static const Color info    = brandBlue;
  static const Color onlineGreen = success;
  static const Color offlineGray = mediumGray;

  // ── Status Badge Fills ────────────────────────────────────────────────────
  static const Color pendingBg    = Color(0xFFFEF3C7);
  static const Color pendingText  = Color(0xFFB45309);
  static const Color acceptedBg   = blue50;
  static const Color acceptedText = brandBlue;
  static const Color ongoingBg    = Color(0xFFF1F5F9);
  static const Color ongoingText  = ucBlack;
  static const Color completedBg  = Color(0xFFD1FAE5);
  static const Color completedText= Color(0xFF059669);
  static const Color cancelledBg  = Color(0xFFFEE2E2);
  static const Color cancelledText= error;

  // ── Dark Mode Desaturated Status Badges (Prevents stark eye strain) ───────
  static const Color darkPendingBg     = Color(0xFF78350F);
  static const Color darkPendingText   = Color(0xFFFCD34D);
  static const Color darkCompletedBg   = Color(0xFF064E3B);
  static const Color darkCompletedText = Color(0xFF34D399);
  static const Color darkCancelledBg   = Color(0xFF7F1D1D);
  static const Color darkCancelledText = Color(0xFFFCA5A5);
  static const Color darkOngoingBg     = Color(0xFF1E3A8A);
  static const Color darkOngoingText   = Color(0xFF93C5FD);

  // ── Financial Signal Colors ───────────────────────────────────────────────
  /// Net Revenue positive — emerald for growth
  static const Color softEmeraldBg = Color(0xFFECFDF5);
  static const Color emeraldText   = Color(0xFF059669);
  /// Expense / Loss — soft rose
  static const Color softRoseBg    = Color(0xFFFEE2E2);
  static const Color roseText      = error;
  /// Pending / Neutral — soft amber
  static const Color softAmberBg   = Color(0xFFFEF3C7);
  static const Color amberText     = Color(0xFFD97706);
  /// Wallet / Balance — brand blue
  static const Color walletAccent     = brandBlue;
  static const Color walletAccentSoft = blue50;

  // ── UI Tint Overlays (Alpha) ──────────────────────────────────────────────
  /// Blue tint 12% — icon backings on blue hero cards
  static const Color goldTint12  = Color(0x1F0052FF);
  static const Color goldTint10  = Color(0x1A0052FF);
  static const Color goldGlow    = Color(0x0A0052FF);
  static const Color goldFocus20 = Color(0x330052FF);

  // ── Soft Accent Fills ─────────────────────────────────────────────────────
  static const Color indigoAccent  = brandBlue;
  static const Color softIndigoBg  = blue50;

  // ── Gradient Presets ──────────────────────────────────────────────────────
  /// Primary action gradient — Hero banners, Reports quick access card
  static const LinearGradient brandGradient = LinearGradient(
    colors: [brandBlue, blue800],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Hero dashboard gradient — deeper, more premium
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0052FF), Color(0xFF1E3A8A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Soft content card gradient — blue50 to white
  static const LinearGradient softCardGradient = LinearGradient(
    colors: [blue50, white],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  /// Success / Earnings gradient
  static const LinearGradient earningsGradient = LinearGradient(
    colors: [Color(0xFF059669), Color(0xFF10B981)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Shadow Presets ────────────────────────────────────────────────────────
  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2)),
  ];

  static const List<BoxShadow> blueShadow = [
    BoxShadow(color: Color(0x1A0052FF), blurRadius: 16, offset: Offset(0, 4)),
  ];

  // ── Dynamic Theme Surface Resolvers ───────────────────────────────────────
  static Color surface(bool isDark) => isDark ? blackBase : backgroundGray;
  static Color card(bool isDark) => isDark ? darkCard : cardWhite;
  static Color border(bool isDark) => isDark ? cardBorderDark : cardBorder;
  static Color textPrimary(bool isDark) => isDark ? textPrimaryDark : textPrimaryLight;
  static Color textSecondary(bool isDark) => isDark ? textSecondaryDark : textSecondaryLight;
  static Color divider(bool isDark) => isDark ? dividerDark : dividerLight;
}

