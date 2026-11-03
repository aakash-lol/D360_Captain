import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// D360 Design System — Booking Status Chip
///
/// Displays booking lifecycle states: pending, accepted, ongoing,
/// completed/settled/approved, canceled/cancelled/denied.
///
/// Light Theme only — all dark-mode conditionals removed (D360 Principle 1).
/// Font: Inter w600 11px — D360 caption token.
/// Radius: 20px — Full pill shape per D360 Principle 4.
class UcStatusChip extends StatelessWidget {
  final String status;
  final bool isSmall;

  const UcStatusChip({
    super.key,
    required this.status,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor   = _getBgColor(status);
    final Color textColor = _getTextColor(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 8 : 10,
        vertical: isSmall ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.trTitle,
        style: ucCaption.copyWith(
          fontSize: isSmall ? 10 : 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  // ── Light Theme Status Colors — D360 approved semantic signal mapping ─────
  Color _getBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return D360Colors.acceptedBg;
      case 'ongoing':
        return D360Colors.ongoingBg;
      case 'completed':
      case 'settled':
      case 'approved':
        return D360Colors.completedBg;
      case 'canceled':
      case 'cancelled':
      case 'denied':
        return D360Colors.cancelledBg;
      default:
        return D360Colors.pendingBg;
    }
  }

  Color _getTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return D360Colors.acceptedText;
      case 'ongoing':
        return D360Colors.ongoingText;
      case 'completed':
      case 'settled':
      case 'approved':
        return D360Colors.completedText;
      case 'canceled':
      case 'cancelled':
      case 'denied':
        return D360Colors.cancelledText;
      default:
        return D360Colors.pendingText;
    }
  }
}
