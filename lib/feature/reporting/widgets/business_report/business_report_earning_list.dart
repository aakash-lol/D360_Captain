import 'package:d360captain/feature/reporting/model/business_report_earning_model.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// D360 Premium Business Report Earning Detail List.
///
/// Design upgrade: All Theme.of(context) replaced with D360Colors tokens.
/// Each booking card is a clean financial statement with Inter typography.
class BusinessReportEarningListView extends StatelessWidget {
  final List<BusinessReportEarningFilterData> filterData;

  const BusinessReportEarningListView({super.key, required this.filterData});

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
            final double netProfit =
                item.bookingDetailsAmounts?.providerEarning ?? 0;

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
                  if (item.id != null) {
                    Get.toNamed(RouteHelper.getBookingDetailsRoute(bookingId: item.id!));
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
                        Row(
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
                              ' #${item.readableId}',
                              style: d360Label.copyWith(
                                color: isDark
                                    ? D360Colors.textPrimaryDark
                                    : D360Colors.brandBlue,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        // Booking amount chip
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: D360Colors.brandBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            PriceConverter.convertPrice(
                                item.totalBookingAmount),
                            style: d360Caption.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Body: Financial breakdown
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _EarningRow(
                            isDark: isDark,
                            label: 'total_service_discount',
                            value: PriceConverter.convertPrice(
                                item.totalDiscountAmount)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'provider_paid_service_discount',
                            value: PriceConverter.convertPrice(item
                                    .bookingDetailsAmounts
                                    ?.discountByProvider ??
                                0)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'total_coupon_discount',
                            value: PriceConverter.convertPrice(
                                item.totalCouponDiscountAmount)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'provider_paid_coupon_discount',
                            value: PriceConverter.convertPrice(item
                                    .bookingDetailsAmounts
                                    ?.couponDiscountByProvider ??
                                0)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'total_campaign_discount',
                            value: PriceConverter.convertPrice(
                                item.totalCampaignDiscountAmount)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'provider_paid_campaign_discount',
                            value: PriceConverter.convertPrice(item
                                    .bookingDetailsAmounts
                                    ?.campaignDiscountByProvider ??
                                0)),

                        const SizedBox(height: 4),
                        Container(
                            height: 1,
                            color: isDark
                                ? D360Colors.dividerDark
                                : D360Colors.dividerLight),
                        const SizedBox(height: 8),

                        _EarningRow(
                          isDark: isDark,
                          label: 'sub_total',
                          value: PriceConverter.convertPrice(
                              item.totalBookingAmount),
                          isBold: true,
                        ),
                        _EarningRow(
                            isDark: isDark,
                            label: 'admin_commission',
                            value: PriceConverter.convertPrice(item
                                    .bookingDetailsAmounts?.adminCommission ??
                                0)),
                        _EarningRow(
                            isDark: isDark,
                            label: 'vat_tax',
                            value: PriceConverter.convertPrice(
                                item.totalTaxAmount)),

                        const SizedBox(height: 4),
                        Container(
                            height: 1,
                            color: isDark
                                ? D360Colors.dividerDark
                                : D360Colors.dividerLight),
                        const SizedBox(height: 8),

                        // Provider Net Income — Highlighted
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'provider_net_income'.trTitle,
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

class _EarningRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final bool isBold;

  const _EarningRow({
    required this.isDark,
    required this.label,
    required this.value,
    this.isBold = false,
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
                fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: d360Label.copyWith(
              color: isDark
                  ? D360Colors.textPrimaryDark
                  : D360Colors.textPrimaryLight,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
