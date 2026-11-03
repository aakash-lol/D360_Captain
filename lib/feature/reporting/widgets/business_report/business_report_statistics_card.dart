import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';

/// D360 Business Report KPI Analytics Card (Type 1)
/// Used in horizontal carousels in Earning & Expense tabs.
/// Fixed width avoids layout ambiguity on small screens.
class BusinessReportStatisticsCard extends StatelessWidget {
  final String icon;
  final String titleAmount;
  final String title;

  const BusinessReportStatisticsCard({
    super.key,
    required this.icon,
    required this.titleAmount,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final formattedPrice = PriceConverter.convertPrice(
      double.tryParse(titleAmount),
      isShowLongPrice: true,
    );

    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isDark
                  ? D360Colors.darkSurfaceVariant
                  : D360Colors.backgroundGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              icon,
              width: 24,
              height: 24,
              errorBuilder: (_, __, ___) => Icon(
                Icons.analytics_rounded,
                size: 22,
                color: isDark ? Colors.white70 : D360Colors.brandBlue,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            formattedPrice,
            style: d360H2.copyWith(
              fontSize: 16,
              color: isDark
                  ? D360Colors.textPrimaryDark
                  : D360Colors.textPrimaryLight,
              letterSpacing: -0.3,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            title.trTitle,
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
