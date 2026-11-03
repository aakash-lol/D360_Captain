import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/model/transaction_report_model.dart';
import 'package:get/get.dart';

/// D360 Premium Transaction Report List View.
/// Completely rebuilt from raw Theme.of(context) to D360 design system.
///
/// Design: Stripe Ledger row style —
///   • Transaction type + date on top row
///   • "To" recipient on second row
///   • Debit / Credit / Balance in a tinted summary row at bottom
class TransactionReportListView extends StatelessWidget {
  final int tabIndex;
  final List<TransactionReportData> transactionReportList;

  const TransactionReportListView({
    super.key,
    required this.tabIndex,
    required this.transactionReportList,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionReportController>(
        builder: (reportController) {
      final isDark = Get.isDarkMode;

      return Column(
        children: [
          if (transactionReportList.isNotEmpty)
            Expanded(
              child: ListView.builder(
                controller: reportController.scrollController,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                itemCount: transactionReportList.length,
                itemBuilder: (context, index) {
                  final item = transactionReportList[index];
                  final debit  = item.debit  ?? 0;
                  final credit = item.credit ?? 0;
                  final isCredit = credit > 0;

                  // To: name
                  final toName = item.toUser?.userType == 'provider-admin'
                      ? Get.find<UserProfileController>()
                              .providerModel
                              ?.content
                              ?.providerInfo
                              ?.companyName ??
                          ''
                      : '${item.toUser?.firstName ?? ''} ${item.toUser?.lastName ?? ''}'.trim();

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: isDark ? D360Colors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isDark
                            ? D360Colors.cardBorderDark
                            : D360Colors.cardBorder,
                      ),
                      boxShadow: isDark ? null : ucCardShadow,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Row 1: transaction type + date
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Transaction type chip
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: isCredit
                                      ? (isDark
                                          ? D360Colors.darkCompletedBg
                                          : D360Colors.completedBg)
                                      : (isDark
                                          ? D360Colors.darkCancelledBg
                                          : D360Colors.cancelledBg),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  item.trxType?.toString().trTitle ?? '',
                                  style: d360Caption.copyWith(
                                    color: isCredit
                                        ? (isDark
                                            ? D360Colors.darkCompletedText
                                            : D360Colors.completedText)
                                        : (isDark
                                            ? D360Colors.darkCancelledText
                                            : D360Colors.cancelledText),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              // Date
                              Text(
                                DateConverter.dateMonthYearTime(
                                  DateConverter.isoUtcStringToLocalDate(
                                      item.createdAt ?? ''),
                                ),
                                style: d360Caption.copyWith(
                                  color: isDark
                                      ? D360Colors.textSecondaryDark
                                      : D360Colors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Row 2: To recipient
                          if (toName.isNotEmpty)
                            Row(
                              children: [
                                Text(
                                  '${'transaction_to'.trTitle}: ',
                                  style: d360Caption.copyWith(
                                    color: isDark
                                        ? D360Colors.textSecondaryDark
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    toName,
                                    style: d360Label.copyWith(
                                      color: isDark
                                          ? D360Colors.textPrimaryDark
                                          : D360Colors.textPrimaryLight,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),

                          if (toName.isNotEmpty) const SizedBox(height: 10),

                          // Row 3: Financial summary
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? D360Colors.blackBase.withValues(alpha: 0.3)
                                  : D360Colors.backgroundGray,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                _TxnAmountCell(
                                  isDark: isDark,
                                  label: 'debit',
                                  amount: PriceConverter.convertPrice(debit),
                                  amountColor: debit > 0
                                      ? D360Colors.error
                                      : (isDark
                                          ? D360Colors.textSecondaryDark
                                          : D360Colors.textSecondaryLight),
                                ),
                                Container(
                                  width: 1,
                                  height: 28,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  color: isDark
                                      ? D360Colors.dividerDark
                                      : D360Colors.dividerLight,
                                ),
                                _TxnAmountCell(
                                  isDark: isDark,
                                  label: 'credit',
                                  amount: PriceConverter.convertPrice(credit),
                                  amountColor: credit > 0
                                      ? D360Colors.success
                                      : (isDark
                                          ? D360Colors.textSecondaryDark
                                          : D360Colors.textSecondaryLight),
                                ),
                                Container(
                                  width: 1,
                                  height: 28,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  color: isDark
                                      ? D360Colors.dividerDark
                                      : D360Colors.dividerLight,
                                ),
                                _TxnAmountCell(
                                  isDark: isDark,
                                  label: 'balance',
                                  amount: PriceConverter.convertPrice(
                                      item.balance),
                                  amountColor: isDark
                                      ? D360Colors.textPrimaryDark
                                      : D360Colors.textPrimaryLight,
                                  isBold: true,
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
            ),

          if (transactionReportList.isEmpty &&
              !reportController.loading)
            const Expanded(
              child: Center(
                child: NoDataScreen(text: "", type: NoDataType.others),
              ),
            ),

          if (reportController.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: CircularProgressIndicator(
                color: D360Colors.brandBlue,
                strokeWidth: 2,
              ),
            ),
        ],
      );
    });
  }
}

class _TxnAmountCell extends StatelessWidget {
  final bool isDark;
  final String label;
  final String amount;
  final Color amountColor;
  final bool isBold;

  const _TxnAmountCell({
    required this.isDark,
    required this.label,
    required this.amount,
    required this.amountColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.trTitle,
            style: d360Caption.copyWith(
              color: isDark
                  ? D360Colors.textSecondaryDark
                  : D360Colors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            amount,
            style: d360Label.copyWith(
              color: amountColor,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
