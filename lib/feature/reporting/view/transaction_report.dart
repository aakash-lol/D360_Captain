import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/help_me.dart';
import 'package:d360captain/feature/reporting/model/transaction_report_model.dart';
import 'package:get/get.dart';

/// D360 Premium Transaction Report Screen
///
/// Design: Stripe Ledger inspired layout
///   1. Statistics horizontal scroll (provider balance, pending, payable etc.)
///   2. Premium pill-style tab selector (All / Debit / Credit)
///   3. Infinite-scroll transaction list
class TransactionReport extends StatefulWidget {
  const TransactionReport({super.key});

  @override
  State<TransactionReport> createState() => _TransactionReportState();
}

class _TransactionReportState extends State<TransactionReport> {
  @override
  void initState() {
    super.initState();
    Get.find<TransactionReportController>().getAllTransactionReportData(1);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionReportController>(
        builder: (transactionReportController) {
      final isDark = Get.isDarkMode;
      final isLandscape = MediaQuery.sizeOf(context).height < 500;

      return Scaffold(
        backgroundColor:
            isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
        appBar: ReportAppBarView(
          title: 'transactions_report'.trTitle,
          fromPage: 'transaction',
          isFiltered: transactionReportController.isFiltered,
        ),
        body: transactionReportController.transactionReportModel != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Active Filter Display ─────────────────────────────────
                  if (transactionReportController.isFiltered)
                    Container(
                      color: isDark ? D360Colors.darkCard : Colors.white,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                      child: const TransactionFilteredWidget(),
                    ),

                  // ── Statistics Scroll Cards ───────────────────────────────
                  TransactionReportStatistics(
                    accountInfo: transactionReportController.accountInfo ??
                        TransactionReportAccountInfo(
                          balancePending: 0,
                          receivedBalance: 0,
                          accountPayable: 0,
                          accountReceivable: 0,
                          totalWithdrawn: 0,
                        ),
                  ),

                  // ── Premium Pill Tab Bar ──────────────────────────────────
                  Container(
                    color: isDark
                        ? D360Colors.blackBase
                        : D360Colors.backgroundGray,
                    padding: EdgeInsets.fromLTRB(16, isLandscape ? 4 : 12, 16, 4),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? D360Colors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? D360Colors.cardBorderDark
                              : D360Colors.cardBorder,
                        ),
                        boxShadow: isDark ? null : ucCardShadow,
                      ),
                      child: TabBar(
                        controller: transactionReportController.tabController,
                        isScrollable: false,
                        indicator: BoxDecoration(
                          color: D360Colors.brandBlue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        indicatorPadding: const EdgeInsets.all(4),
                        indicatorSize: TabBarIndicatorSize.tab,
                        unselectedLabelColor: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                        labelColor: Colors.white,
                        dividerColor: Colors.transparent,
                        labelStyle:
                            d360Label.copyWith(fontWeight: FontWeight.w700),
                        unselectedLabelStyle: d360Label,
                        padding: const EdgeInsets.all(4),
                        tabs: [
                          SizedBox(
                            height: 38,
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('all'.trTitle),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 38,
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('debit'.trTitle),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 38,
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('credit'.trTitle),
                              ),
                            ),
                          ),
                        ],
                        onTap: (index) async {
                          if (isRedundentClick(DateTime.now())) return;
                          if (index == 0) {
                            Get.find<TransactionReportController>()
                                .getAllTransactionReportData(1);
                          } else if (index == 1) {
                            Get.find<TransactionReportController>()
                                .getDebitTransactionReportData(1);
                          } else {
                            Get.find<TransactionReportController>()
                                .getCreditTransactionReportData(1);
                          }
                        },
                      ),
                    ),
                  ),

                  // ── Transaction List ──────────────────────────────────────
                  Expanded(
                    child: TabBarView(
                      controller: transactionReportController.tabController,
                      children: [
                        TransactionReportListView(
                          tabIndex: 0,
                          transactionReportList:
                              transactionReportController.allTransactionList,
                        ),
                        TransactionReportListView(
                          tabIndex: 1,
                          transactionReportList:
                              transactionReportController.debitTransactionList,
                        ),
                        TransactionReportListView(
                          tabIndex: 2,
                          transactionReportList:
                              transactionReportController.creditTransactionList,
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : const Center(child: TransactionReportListShimmer()),
      );
    });
  }
}
