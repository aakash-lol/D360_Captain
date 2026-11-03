import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// D360 Design System — KPI Metric Card
///
/// Used for the Dashboard 2-card operational KPI block.
/// Light Theme only — dark mode conditionals removed.
///
/// Design Tokens:
///   • Card radius: 16px (radiusCard)
///   • Icon backing: 38×38dp with semantic color fill
///   • Value: Inter w600 18px, tabular lining for financial alignment
///   • Label: Inter w500 11px caption (d360Caption)
///   • Touch target: full card is tappable (≥ 48dp height)
class UcStatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback? onTap;

  const UcStatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: D360Colors.blue50,
        highlightColor: D360Colors.blue50.withValues(alpha: 0.5),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: D360Colors.cardBorder, width: 1.0),
            boxShadow: ucCardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: iconBgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: iconColor, size: 20),
                  ),
                  if (onTap != null)
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: D360Colors.textSecondaryLight,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: d360H2.copyWith(
                  fontSize: 18,
                  color: D360Colors.textPrimaryLight,
                  letterSpacing: -0.4,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                label.trTitle,
                style: d360Caption.copyWith(color: D360Colors.textSecondaryLight),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
