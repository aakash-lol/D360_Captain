import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';

class CustomThemeColors extends ThemeExtension<CustomThemeColors> {
  final Map<String, Color> buttonBackgroundColorMap;
  final Map<String, Color> buttonTextColorMap;
  final Color error;
  final Color success;
  final Color info;
  final Color warning;
  final Color cardColor;
  final List<BoxShadow>? shadow;
  final List<BoxShadow>? lightShadow;
  final List<BoxShadow>? cardShadow;
  final List<BoxShadow>? cardBottomShadow;
  final Color? earningStatisticBorderColor;

  const CustomThemeColors({
    required this.buttonBackgroundColorMap,
    required this.buttonTextColorMap,
    required this.error,
    required this.success,
    required this.info,
    required this.warning,
    required this.cardColor,
    required this.shadow,
    required this.lightShadow,
    required this.cardShadow,
    required this.cardBottomShadow,
    required this.earningStatisticBorderColor,
  });

  factory CustomThemeColors.light() => const CustomThemeColors(
    buttonBackgroundColorMap: {
      'pending': Color(0xFFFEF3C7),
      'accepted': Color(0xFFE0F2FE),
      'ongoing': Color(0xFFF3F4F6),
      'completed': Color(0xFFDCFCE7),
      'settled': Color(0xFFECFDF5),
      'canceled': Color(0xFFFEE2E2),
      'approved': Color(0xFFDCFCE7),
      'expired': Color(0xFFF3F4F6),
      'running': Color(0xFFFEF3C7),
      'denied': Color(0xFFFEE2E2),
      'paused': Color(0xFFE0F2FE),
      'resumed': Color(0xFFDCFCE7),
      'resume': Color(0xFFDCFCE7),
      'subscription_purchase': Color(0xFFFEF3C7),
      'subscription_renew': Color(0xFFDCFCE7),
      'subscription_shift': Color(0xFFE0F2FE),
      'subscription_refund': Color(0xFFF3E8FF),
    },
    buttonTextColorMap: {
      'pending': Color(0xFFD97706),
      'accepted': Color(0xFF0284C7),
      'ongoing': D360Colors.ucBlack,
      'completed': Color(0xFF16A34A),
      'settled': Color(0xFF059669),
      'canceled': Color(0xFFDC2626),
      'approved': Color(0xFF16A34A),
      'expired': Color(0xFF6B7280),
      'running': Color(0xFFD97706),
      'denied': Color(0xFFDC2626),
      'paused': Color(0xFF0284C7),
      'resumed': Color(0xFF16A34A),
      'resume': Color(0xFF16A34A),
      'subscription_purchase': Color(0xFFD97706),
      'subscription_renew': Color(0xFF16A34A),
      'subscription_shift': Color(0xFF0284C7),
      'subscription_refund': Color(0xFF7E22CE),
    },
    error: D360Colors.error,
    success: D360Colors.success,
    info: D360Colors.info,
    warning: D360Colors.warning,
    cardColor: Colors.white,
    shadow: null,
    lightShadow: null,
    cardShadow: null,
    cardBottomShadow: null,
    earningStatisticBorderColor: Color(0xFFE5E7EB),
  );

  factory CustomThemeColors.dark() => const CustomThemeColors(
    buttonBackgroundColorMap: {
      'pending': Color(0xFF78350F),
      'accepted': Color(0xFF075985),
      'ongoing': Color(0xFF374151),
      'completed': Color(0xFF14532D),
      'settled': Color(0xFF064E3B),
      'canceled': Color(0xFF7F1D1D),
      'approved': Color(0xFF14532D),
      'expired': Color(0xFF374151),
      'running': Color(0xFF78350F),
      'denied': Color(0xFF7F1D1D),
      'paused': Color(0xFF075985),
      'resumed': Color(0xFF14532D),
      'resume': Color(0xFF14532D),
      'subscription_purchase': Color(0xFF78350F),
      'subscription_renew': Color(0xFF14532D),
      'subscription_shift': Color(0xFF075985),
      'subscription_refund': Color(0xFF581C87),
    },
    buttonTextColorMap: {
      'pending': Color(0xFFFBBF24),
      'accepted': Color(0xFF38BDF8),
      'ongoing': D360Colors.goldDark,
      'completed': Color(0xFF4ADE80),
      'settled': Color(0xFF34D399),
      'canceled': Color(0xFFF87171),
      'approved': Color(0xFF4ADE80),
      'expired': Color(0xFF9CA3AF),
      'running': Color(0xFFFBBF24),
      'denied': Color(0xFFF87171),
      'paused': Color(0xFF38BDF8),
      'resumed': Color(0xFF4ADE80),
      'resume': Color(0xFF4ADE80),
      'subscription_purchase': Color(0xFFFBBF24),
      'subscription_renew': Color(0xFF4ADE80),
      'subscription_shift': Color(0xFF38BDF8),
      'subscription_refund': Color(0xFFC084FC),
    },
    error: D360Colors.error,
    success: D360Colors.success,
    info: D360Colors.info,
    warning: D360Colors.warning,
    cardColor: D360Colors.darkCard,
    shadow: null,
    lightShadow: null,
    cardShadow: null,
    cardBottomShadow: null,
    earningStatisticBorderColor: Color(0xFF2C2C2E),
  );

  @override
  CustomThemeColors copyWith({
    Map<String, Color>? buttonBackgroundColorMap,
    Map<String, Color>? buttonTextColorMap,
  }) {
    return CustomThemeColors(
      buttonBackgroundColorMap: buttonBackgroundColorMap ?? this.buttonBackgroundColorMap,
      buttonTextColorMap: buttonTextColorMap ?? this.buttonTextColorMap,
      error: error,
      success: success,
      info: info,
      warning: warning,
      cardColor: cardColor,
      shadow: shadow,
      lightShadow: lightShadow,
      cardShadow: cardShadow,
      cardBottomShadow: cardBottomShadow,
      earningStatisticBorderColor: earningStatisticBorderColor,
    );
  }

  @override
  CustomThemeColors lerp(ThemeExtension<CustomThemeColors>? other, double t) {
    if (other is! CustomThemeColors) return this;
    return CustomThemeColors(
      buttonBackgroundColorMap: buttonBackgroundColorMap,
      buttonTextColorMap: buttonTextColorMap,
      error: error,
      success: success,
      info: info,
      warning: warning,
      cardColor: cardColor,
      shadow: shadow,
      lightShadow: lightShadow,
      cardShadow: cardShadow,
      cardBottomShadow: cardBottomShadow,
      earningStatisticBorderColor: earningStatisticBorderColor,
    );
  }
}
