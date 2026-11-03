import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';

/// D360 Premium Booking Status Summary Grid.
///
/// Design change from original:
///   OLD: 4 tiny cards in a single row — too cramped, labels clip on small phones.
///   NEW: 2×2 grid layout — each card has breathing room, clear hierarchy.
///       Status accent border on left edge for visual scan (inspired by Linear).
class BookingCountWidget extends StatelessWidget {
  final String totalBookings;
  final String ongoing;
  final String completed;
  final String canceled;

  const BookingCountWidget({
    super.key,
    required this.totalBookings,
    required this.ongoing,
    required this.completed,
    required this.canceled,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  color: D360Colors.brandBlue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'booking_summary'.trTitle,
                style: d360H3.copyWith(
                  color: isDark
                      ? D360Colors.textPrimaryDark
                      : D360Colors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 2×2 Status Grid
          Row(
            children: [
              Expanded(
                child: _BookingStatusCard(
                  count: totalBookings,
                  label: 'total',
                  accentColor: D360Colors.brandBlue,
                  bgColor: D360Colors.blue50,
                  icon: Icons.format_list_bulleted_rounded,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _BookingStatusCard(
                  count: ongoing,
                  label: 'ongoing',
                  accentColor: D360Colors.warning,
                  bgColor: D360Colors.softAmberBg,
                  icon: Icons.autorenew_rounded,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _BookingStatusCard(
                  count: completed,
                  label: 'completed',
                  accentColor: D360Colors.success,
                  bgColor: D360Colors.completedBg,
                  icon: Icons.check_circle_outline_rounded,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _BookingStatusCard(
                  count: canceled,
                  label: 'canceled',
                  accentColor: D360Colors.error,
                  bgColor: D360Colors.cancelledBg,
                  icon: Icons.cancel_outlined,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Premium booking status card with left-edge accent border.
class _BookingStatusCard extends StatelessWidget {
  final String count;
  final String label;
  final Color accentColor;
  final Color bgColor;
  final IconData icon;
  final bool isDark;

  const _BookingStatusCard({
    required this.count,
    required this.label,
    required this.accentColor,
    required this.bgColor,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Row(
        children: [
          // Left accent bar
          Container(
            width: 3,
            height: 36,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          // Icon
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: isDark ? D360Colors.darkSurfaceVariant : bgColor,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 18, color: accentColor),
          ),
          const SizedBox(width: 10),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count,
                  style: d360H2.copyWith(
                    color: isDark
                        ? D360Colors.textPrimaryDark
                        : D360Colors.textPrimaryLight,
                    fontSize: 18,
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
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
          ),
        ],
      ),
    );
  }
}

// Legacy compatibility: InfoCard retained for any other usages
class InfoCard extends StatelessWidget {
  final String count;
  final String title;
  final Color color;

  const InfoCard({
    super.key,
    required this.count,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            count,
            style: d360H2.copyWith(
              fontSize: 18,
              color: isDark ? Colors.white : color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            title,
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
