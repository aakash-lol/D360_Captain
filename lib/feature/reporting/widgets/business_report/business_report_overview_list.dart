import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/feature/reporting/model/business_report_overview_model.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';

/// D360 Premium Business Overview List.
///
/// Design changes from original:
///   OLD: Raw Theme.of(context) colors, generic card layout, old typography.
///   NEW: D360 design system tokens, Inter typography, clean row-label formatting.
///
/// Each row shows the profitability breakdown for a time period with
/// a clear net profit highlight at the bottom.
class BusinessReportOverviewListView extends StatelessWidget {
  final List<Amounts> filterData;

  const BusinessReportOverviewListView({super.key, required this.filterData});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    if (filterData.isEmpty) {
      return SizedBox(
        height: Get.height * 0.35,
        child: const Center(
          child: NoDataScreen(text: "", type: NoDataType.others),
        ),
      );
    }

    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: filterData.length,
          itemBuilder: (context, index) {
            final item = filterData[index];

            final double totalEarning    = item.providerEarning ?? 0;
            final double tax             = item.serviceTax ?? 0;
            final double discount        = item.discountByProvider ?? 0;
            final double couponDiscount  = item.couponDiscountByProvider ?? 0;
            final double campaignDiscount= item.campaignDiscountByProvider ?? 0;
            final double totalExpense    = discount + couponDiscount + campaignDiscount;
            final double netProfit       = totalEarning;
            final double netProfitRate   = totalEarning != 0
                ? (netProfit * 100) / totalEarning
                : 0;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isDark ? D360Colors.darkCard : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
                ),
                boxShadow: isDark ? null : ucCardShadow,
              ),
              child: Column(
                children: [
                  // Header: Net Profit Rate badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? D360Colors.brandBlue.withValues(alpha: 0.12)
                          : D360Colors.blue50,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'net_profit_rate'.trTitle,
                          style: d360Label.copyWith(
                            color: isDark
                                ? D360Colors.textPrimaryDark
                                : D360Colors.brandBlue,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: D360Colors.brandBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${netProfitRate.toStringAsFixed(1)}%',
                            style: d360Caption.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Body: Breakdown rows
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _OverviewRow(
                          isDark: isDark,
                          label: 'total_earning',
                          value: PriceConverter.convertPrice(totalEarning),
                          valueColor: isDark
                              ? D360Colors.textPrimaryDark
                              : D360Colors.textPrimaryLight,
                        ),
                        const SizedBox(height: 8),
                        _OverviewRow(
                          isDark: isDark,
                          label: 'total_expenses',
                          value: PriceConverter.convertPrice(totalExpense),
                          valueColor: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                        ),
                        const SizedBox(height: 8),
                        _OverviewRow(
                          isDark: isDark,
                          label: 'tax',
                          value: PriceConverter.convertPrice(tax),
                          valueColor: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                        ),
                        const SizedBox(height: 12),
                        // Divider
                        Container(
                          height: 1,
                          color: isDark
                              ? D360Colors.dividerDark
                              : D360Colors.dividerLight,
                        ),
                        const SizedBox(height: 12),
                        // Net Profit — highlighted
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'net_profit'.trTitle,
                              style: d360Label.copyWith(
                                color: isDark
                                    ? D360Colors.textPrimaryDark
                                    : D360Colors.textPrimaryLight,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              PriceConverter.convertPrice(netProfit),
                              style: d360H3.copyWith(
                                color: D360Colors.brandBlue,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        if (Get.find<BusinessReportController>().isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: CircularProgressIndicator(
              color: D360Colors.brandBlue,
              strokeWidth: 2,
            ),
          ),

        const SizedBox(height: 24),
      ],
    );
  }
}

class _OverviewRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final Color valueColor;

  const _OverviewRow({
    required this.isDark,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label.trTitle,
          style: d360Body.copyWith(
            color: isDark
                ? D360Colors.textSecondaryDark
                : D360Colors.textSecondaryLight,
          ),
        ),
        Text(
          value,
          style: d360Label.copyWith(color: valueColor),
        ),
      ],
    );
  }
}
