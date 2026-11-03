import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// D360 Business Intelligence Report Screen
///
/// Layout hierarchy (Stripe Dashboard inspired):
///   1. AppBar with filter action
///   2. Active filter chip row (when filtered)
///   3. Premium custom tab selector (Overview / Earnings / Expenses)
///   4. TabBarView — scrollable content per tab
class BusinessReport extends StatelessWidget {
  const BusinessReport({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return GetBuilder<BusinessReportController>(
        builder: (businessReportController) {
      return Scaffold(
        backgroundColor:
            isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
        appBar: ReportAppBarView(
          title: 'business_report'.trTitle,
          fromPage: 'report',
          isFiltered: businessReportController.isFiltered,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Active Filter Display ───────────────────────────────────────
            if (businessReportController.isFiltered)
              Container(
                color: isDark ? D360Colors.darkCard : Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: const BusinessReportFilteredWidget(),
              ),

            // ── Premium Tab Bar ─────────────────────────────────────────────
            Container(
              color: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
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
                  controller:
                      businessReportController.businessReportTabController,
                  // Full-width tabs (no horizontal scroll)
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
                  labelStyle: d360Label.copyWith(fontWeight: FontWeight.w700),
                  unselectedLabelStyle: d360Label,
                  padding: const EdgeInsets.all(4),
                  tabs: [
                    SizedBox(
                      height: 38,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('overview'.trTitle),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 38,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('earning_report'.trTitle),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 38,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('expense_report'.trTitle),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),

            // ── Tab Content ─────────────────────────────────────────────────
            Expanded(
              child: TabBarView(
                controller:
                    businessReportController.businessReportTabController,
                children: const [
                  BusinessReportView(fromPage: 'overview'),
                  BusinessReportView(fromPage: 'earning'),
                  BusinessReportView(fromPage: 'expense'),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
