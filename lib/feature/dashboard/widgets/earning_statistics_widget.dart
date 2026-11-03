import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EarningStatisticsWidget extends StatelessWidget {
  const EarningStatisticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (dashboardController) {
        final earningData = dashboardController.earningDataModel;

        return Skeletonizer(
          enabled: earningData == null,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeDefault),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UC Section header
                Row(
                  children: [
                    Text(
                      'earning_statistics'.tr,
                      style: robotoBold.copyWith(
                        fontSize: 16,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const ReportNavigationView());
                      },
                      child: Text(
                        'view_all'.tr,
                        style: robotoMedium.copyWith(
                          fontSize: 13,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Cards row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _EarningCard(
                        period: 'this_week'.tr,
                        amount: earningData?.thisWeek?.total ?? 0.0,
                        change: earningData?.thisWeek?.change ?? 0.0,
                        periodLabel: 'from_last_week'.tr,
                      ),
                      const SizedBox(width: 12),
                      _EarningCard(
                        period: 'this_month'.tr,
                        amount: earningData?.thisMonth?.total ?? 0.0,
                        change: earningData?.thisMonth?.change ?? 0.0,
                        periodLabel: 'from_last_month'.tr,
                      ),
                      const SizedBox(width: 12),
                      _EarningCard(
                        period: 'this_year'.tr,
                        amount: earningData?.thisYear?.total ?? 0.0,
                        change: earningData?.thisYear?.change ?? 0.0,
                        periodLabel: 'from_last_year'.tr,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EarningCard extends StatelessWidget {
  final String period;
  final double amount;
  final double change;
  final String periodLabel;

  const _EarningCard({
    required this.period,
    required this.amount,
    required this.change,
    required this.periodLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final isPositive = change >= 0;
    final changeColor = isPositive ? D360Colors.success : D360Colors.error;

    return Container(
      width: 155,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Period label
          Text(
            period,
            style: robotoMedium.copyWith(
              fontSize: 12,
              color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          // Amount
          Text(
            PriceConverter.convertPrice(amount, isShowLongPrice: true),
            style: robotoBold.copyWith(
              fontSize: 17,
              color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          // Change indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: changeColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                  size: 10,
                  color: changeColor,
                ),
                const SizedBox(width: 2),
                Flexible(
                  child: Text(
                    '${isPositive ? '+' : ''}$change%',
                    style: robotoBold.copyWith(
                      fontSize: 10,
                      color: changeColor,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
