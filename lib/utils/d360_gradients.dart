import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// D360 Design System — Gradient Token Registry
///
/// Gradients are used for: Hero banners, Primary CTA buttons,
/// financial accent cards, and data visualization fill areas.
///
/// All gradients are light-theme optimised — no dark surface gradients.
class D360Gradients {
  D360Gradients._();

  /// Primary CTA gradient — Brand blue (Main action buttons, hero banners).
  /// Replaces old dark navy/indigo. Matches D360Colors.brandGradient.
  static const LinearGradient gold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [D360Colors.brandBlue, D360Colors.blue800],
    stops: [0.0, 1.0],
  );

  /// Soft blue sheen overlay — For use on top of blue hero cards.
  static const LinearGradient goldSheen = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x22FFFFFF), Color(0x05FFFFFF)],
    stops: [0.0, 1.0],
  );

  /// Earnings / success gradient — Emerald green for positive financial cards.
  static const LinearGradient earnings = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF059669), Color(0xFF10B981)],
  );

  /// Soft neutral card gradient — blue50 to white for content cards.
  static const LinearGradient softCard = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [D360Colors.blue50, D360Colors.white],
  );

  /// Hero dashboard gradient — deep premium blue for the Today's Insight card.
  static const LinearGradient hero = LinearGradient(
    colors: [Color(0xFF0052FF), Color(0xFF1E3A8A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
