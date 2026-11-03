import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/model/business_report_expense_model.dart';
import 'package:get/get.dart';

/// D360 Premium Business Expense List View
/// Upgraded from raw Theme.of(context) to D360 design system tokens.
class BusinessReportExpenseListView extends StatelessWidget {
  final List<BusinessReportFilterData> filterData;

  const BusinessReportExpenseListView({super.key, required this.filterData});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    if (filterData.isEmpty) {
      return SizedBox(
        height: Get.height * 0.33,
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
            final double normalDiscount   = item.discountByProvider ?? 0;
            final double couponDiscount   = item.couponDiscountByProvider ?? 0;
            final double campaignDiscount = item.campaignDiscountByProvider ?? 0;
            final double totalExpense     = normalDiscount + couponDiscount + campaignDiscount;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isDark ? D360Colors.darkCard : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? D360Colors.cardBorderDark
                      : D360Colors.cardBorder,
                ),
                boxShadow: isDark ? null : ucCardShadow,
              ),
              child: InkWell(
                onTap: () {
                  final bId = item.bookingId ?? item.booking?.id;
                  if (bId != null) {
                    Get.toNamed(RouteHelper.getBookingDetailsRoute(bookingId: bId));
                  }
                },
                borderRadius: BorderRadius.circular(16),
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: Booking ID
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? D360Colors.softRoseBg.withValues(alpha: 0.08)
                          : D360Colors.softRoseBg,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'booking_id'.trTitle,
                          style: d360Label.copyWith(
                            color: isDark
                                ? D360Colors.textSecondaryDark
                                : D360Colors.textSecondaryLight,
                          ),
                        ),
                        Text(
                          ' #${item.booking?.readableId?.toString() ?? ''}',
                          style: d360Label.copyWith(
                            color: D360Colors.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Body: Expense breakdown
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _ExpenseRow(
                          isDark: isDark,
                          label: 'normal_discount',
                          value: PriceConverter.convertPrice(
                              double.tryParse(
                                  item.discountByProvider.toString())),
                        ),
                        _ExpenseRow(
                          isDark: isDark,
                          label: 'coupon_discount',
                          value: PriceConverter.convertPrice(
                              double.tryParse(
                                  item.couponDiscountByProvider.toString())),
                        ),
                        _ExpenseRow(
                          isDark: isDark,
                          label: 'campaign_discount',
                          value: PriceConverter.convertPrice(
                              double.tryParse(
                                  item.campaignDiscountByProvider.toString())),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 1,
                          color: isDark
                              ? D360Colors.dividerDark
                              : D360Colors.dividerLight,
                        ),
                        const SizedBox(height: 8),
                        // Total Expense — highlighted in error red
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'total_expense'.trTitle,
                              style: d360Label.copyWith(
                                color: isDark
                                    ? D360Colors.textPrimaryDark
                                    : D360Colors.textPrimaryLight,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              PriceConverter.convertPrice(totalExpense),
                              style: d360H3.copyWith(
                                color: D360Colors.error,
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

class _ExpenseRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;

  const _ExpenseRow({
    required this.isDark,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label.trTitle,
              style: d360Body.copyWith(
                color: isDark
                    ? D360Colors.textSecondaryDark
                    : D360Colors.textSecondaryLight,
              ),
            ),
          ),
          Text(
            value,
            style: d360Label.copyWith(
              color: isDark
                  ? D360Colors.textPrimaryDark
                  : D360Colors.textPrimaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
