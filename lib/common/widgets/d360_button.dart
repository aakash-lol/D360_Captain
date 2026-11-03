import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/common/widgets/d360_tappable.dart';

// ── D360 Button Variants ──────────────────────────────────────────────────────
// primary   — Solid brand-blue gradient. Main CTAs (Accept, Submit, Create).
// secondary — Ghost outline on white. Secondary actions (Cancel, Skip).
// danger    — Solid red. Destructive actions (Decline, Delete).
enum D360ButtonVariant { primary, secondary, danger }

/// D360 Design System — Standard Button Component.
///
/// Minimum height: 52dp default (≥ 48dp field-safety requirement).
/// Font: Inter w700 — matches D360 typography token [d360Button].
/// Radius: 12px — D360 Geometry Token for inputs & buttons.
class D360Button extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final D360ButtonVariant variant;
  final double height;
  final double? width;
  final Widget? leading;
  final Widget? trailing;

  const D360Button({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.variant = D360ButtonVariant.primary,
    this.height = 52,
    this.width,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isPrimary   = variant == D360ButtonVariant.primary;
    final isDanger    = variant == D360ButtonVariant.danger;

    final Color fgColor = (isPrimary || isDanger)
        ? Colors.white
        : D360Colors.textPrimaryLight;

    final child = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 8)],
              Text(
                label,
                style: d360Button.copyWith(color: fgColor, letterSpacing: 0.3),
              ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ],
          );

    final BoxDecoration decoration;
    if (isPrimary) {
      decoration = BoxDecoration(
        gradient: D360Colors.brandGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: D360Colors.goldGlow, blurRadius: 12, offset: Offset(0, 4)),
        ],
      );
    } else if (isDanger) {
      decoration = BoxDecoration(
        color: D360Colors.error,
        borderRadius: BorderRadius.circular(12),
      );
    } else {
      decoration = BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: D360Colors.cardBorder, width: 1.5),
      );
    }

    return D360Tappable(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height,
        width: width,
        alignment: Alignment.center,
        decoration: onTap == null
            ? decoration.copyWith(
                gradient: null,
                color: D360Colors.mediumGray.withValues(alpha: 0.5),
              )
            : decoration,
        child: child,
      ),
    );
  }
}
