import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';

/// D360 Premium Booking Financial Amount Summary Card.
///
/// Design: Three-panel layout (Total | Due | Settled) using
/// semantic color coding. Tooltip controllers kept for backward compatibility
/// but not used visually (replaced with cleaner indicators).
class BookingAmountWidget extends StatelessWidget {
  final String totalBookingAmount;
  final String dueAmount;
  final String settledAmount;
  final JustTheController dueTooltipController;
  final JustTheController settledTooltipController;

  const BookingAmountWidget({
    super.key,
    required this.totalBookingAmount,
    required this.dueAmount,
    required this.settledAmount,
    required this.dueTooltipController,
    required this.settledTooltipController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  color: D360Colors.success,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'financial_summary'.trTitle,
                style: d360H3.copyWith(
                  color: isDark
                      ? D360Colors.textPrimaryDark
                      : D360Colors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Hero Total Amount Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF059669), Color(0xFF065F46)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: greenShadow,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'total_booking_value'.trTitle,
                      style: d360Caption.copyWith(
                        color: Colors.white.withValues(alpha: 0.75),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      PriceConverter.convertPrice(
                          double.tryParse(totalBookingAmount)),
                      style: d360Display.copyWith(
                        color: Colors.white,
                        fontSize: 26,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Due & Settled Row
          Row(
            children: [
              Expanded(
                child: _FinancialSplitCard(
                  isDark: isDark,
                  label: 'due_amount',
                  amount: dueAmount,
                  amountColor: D360Colors.error,
                  bgColor: D360Colors.softRoseBg,
                  icon: Icons.pending_actions_rounded,
                  iconColor: D360Colors.error,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _FinancialSplitCard(
                  isDark: isDark,
                  label: 'already_settled',
                  amount: settledAmount,
                  amountColor: D360Colors.success,
                  bgColor: D360Colors.completedBg,
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: D360Colors.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FinancialSplitCard extends StatelessWidget {
  final bool isDark;
  final String label;
  final String amount;
  final Color amountColor;
  final Color bgColor;
  final IconData icon;
  final Color iconColor;

  const _FinancialSplitCard({
    required this.isDark,
    required this.label,
    required this.amount,
    required this.amountColor,
    required this.bgColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? D360Colors.cardBorderDark
              : amountColor.withValues(alpha: 0.15),
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isDark ? D360Colors.darkSurfaceVariant : bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(
            PriceConverter.convertPrice(double.tryParse(amount)),
            style: d360H3.copyWith(
              color: amountColor,
              fontSize: 15,
              letterSpacing: -0.3,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label.trTitle,
            style: d360Caption.copyWith(
              color: isDark
                  ? D360Colors.textSecondaryDark
                  : D360Colors.textSecondaryLight,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
