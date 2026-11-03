import 'package:flutter/material.dart';
import 'package:d360captain/utils/styles.dart';

/// D360 Design System — Status Badge
///
/// Used for ad status chips, serviceman status, and subscription states.
/// For booking status (pending/accepted/ongoing/completed/cancelled) use [UcStatusChip].
///
/// Always uses semantic colors from D360Colors per the approved status badge mapping.
/// Font: Inter w500 11px — D360 label token [d360LabelSm].
class D360StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final bool upperCase;

  const D360StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.upperCase = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 1),
      ),
      child: Text(
        upperCase ? label.toUpperCase() : label,
        style: d360LabelSm.copyWith(
          color: color,
          letterSpacing: upperCase ? 0.8 : 0.1,
        ),
      ),
    );
  }
}
