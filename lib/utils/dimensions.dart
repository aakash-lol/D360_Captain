import 'package:get/get.dart';

class Dimensions {
  static double fontSizeExtraSmall = Get.context!.width >= 1300 ? 14 : 10;
  static double fontSizeSmall = Get.context!.width >= 1300 ? 16 : 12;
  static double fontSizeDefault = Get.context!.width >= 1300 ? 18 : 14;
  static double fontSizeLarge = Get.context!.width >= 1300 ? 20 : 16;
  static double fontSizeExtraLarge = Get.context!.width >= 1300 ? 22 : 18;
  static double fontSizeOverLarge = Get.context!.width >= 1300 ? 28 : 24;

  static const double paddingSizeTini = 3.0;
  static const double paddingSizeExtraSmall = 5.0;
  static const double paddingSizeEight = 8.0;
  static const double paddingSizeSmall = 10.0;
  static const double paddingSizeDefault = 15.0;
  static const double paddingSizeLarge = 20.0;
  static const double paddingSizeExtraLarge = 25.0;
  static const double paddingThirty = 30.0;
  static const double paddingSizeExtraMoreLarge = 35.0;

  // ── D360 Geometry Tokens (P1.4) ─────────────────────────────────────────
  /// Standard horizontal page margin — applied to all full-width sections.
  static const double pageHorizontalPadding = 16.0;

  /// Cards & modals — 16px per D360 Principle 4.
  static const double radiusCard  = 16.0;

  /// Inputs, buttons, inner card blocks — 12px per D360 Principle 4.
  static const double radiusInput = 12.0;

  /// Chip badges, pill indicators, avatar online dots — 50px (fully rounded).
  static const double radiusPill  = 50.0;

  /// Minimum touch target — D360 Principle 4: Ergonomic Field Safety.
  static const double minTouchTarget = 48.0;

  // ── Legacy Radius Tokens (preserved for backward compatibility) ──────────
  static const double radiusSmall = 5.0;
  static const double radiusDefault = 10.0;
  static const double radiusLarge = 15.0;
  static const double radiusExtraLarge = 20.0;
  static const double languageScreenLogo = 120.0;
  static const double logoWidth = 130.0;
  static const double imageSize = 50.0;

  static const double webMaxWidth = 1170;
  static const double signUpAppbarHeight = 90;
  static const double invoiceImageWidth = 6;
  static const double invoiceImageHeight = 2;
}