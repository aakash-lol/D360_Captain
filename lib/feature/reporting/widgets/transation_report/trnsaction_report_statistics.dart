import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/feature/reporting/model/transaction_report_model.dart';
import 'package:get/get.dart';

/// Modern Urban Company Transaction Report Statistics cards.
class TransactionReportStatistics extends StatelessWidget {
  final TransactionReportAccountInfo accountInfo;
  const TransactionReportStatistics({super.key, required this.accountInfo});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    double providerBalance =
        (accountInfo.totalWithdrawn ?? 0) + (accountInfo.receivedBalance ?? 0);

    final itemsTitle = [
      'provider_balance',
      'pending_balance',
      'commission_given',
      'account_payable',
      'account_receivable'
    ];
    final itemsAmount = [
      providerBalance.toString(),
      (accountInfo.balancePending ?? 0).toString(),
      (accountInfo.totalWithdrawn ?? 0).toString(),
      (accountInfo.accountPayable ?? 0).toString(),
      (accountInfo.accountReceivable ?? 0).toString()
    ];
    final accentColors = [
      const Color(0xFF2563EB),
      const Color(0xFF059669),
      const Color(0xFFD97706),
      const Color(0xFF7C3AED),
      const Color(0xFFDC2626),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
        ),
      ),
      child: SizedBox(
        height: 94,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: itemsTitle.length,
          itemBuilder: (context, index) {
            final color = accentColors[index];

            return Container(
              width: 170,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark
                    ? D360Colors.darkSurfaceVariant
                    : color.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: color.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    PriceConverter.convertPrice(
                        double.tryParse(itemsAmount[index])),
                    style: robotoBold.copyWith(
                      fontSize: 17,
                      color: isDark ? Colors.white : color,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    itemsTitle[index].trTitle,
                    style: ucCaption.copyWith(
                      fontSize: 12,
                      color: isDark
                          ? D360Colors.textSecondaryDark
                          : D360Colors.textSecondaryLight,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
