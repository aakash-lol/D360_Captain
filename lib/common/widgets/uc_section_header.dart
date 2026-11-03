import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// D360 Design System — Section Header
///
/// Displays a bold section title with an optional right-aligned text action.
/// Light Theme only — dark mode conditionals removed.
///
/// Usage:
///   UcSectionHeader(title: 'recent_bookings')
///   UcSectionHeader(title: 'my_ads', actionLabel: 'manage', onAction: () => ...)
class UcSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const UcSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title.trTitle,
            style: d360H2.copyWith(
              fontSize: 16,
              color: D360Colors.textPrimaryLight,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (actionLabel != null && onAction != null)
          GestureDetector(
            onTap: onAction,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Text(
                actionLabel!.trTitle,
                style: d360Label.copyWith(
                  fontSize: 13,
                  color: D360Colors.brandBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
