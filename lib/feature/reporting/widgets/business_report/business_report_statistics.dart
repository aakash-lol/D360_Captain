import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/model/business_report_earning_model.dart';
import 'package:get/get.dart';

/// D360 Executive Business Intelligence KPI Grid
///
/// Design philosophy (Stripe / Urban Company Partner):
///   • Grid/Column adaptive layout (NO clipping, NO off-screen hidden cards).
///   • Portrait: 2-column or full-width hero cards.
///   • Landscape: 3 or 4-column adaptive layout.
///   • Every numeric uses Inter tabular lining and text scaling protection.
class BusinessReportStatistics extends StatelessWidget {
  final String fromPage;
  final BusinessReportController reportController;

  const BusinessReportStatistics({
    super.key,
    required this.fromPage,
    required this.reportController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: LayoutBuilder(builder: (context, constraints) {
        final isLandscape = constraints.maxWidth > 550;

        if (fromPage == 'expense') {
          return _ExpenseKpiGrid(
            reportController: reportController,
            isDark: isDark,
            isLandscape: isLandscape,
          );
        } else if (fromPage == 'earning') {
          return _EarningKpiGrid(
            reportController: reportController,
            isDark: isDark,
            isLandscape: isLandscape,
          );
        } else {
          return _OverviewKpiGrid(
            reportController: reportController,
            isDark: isDark,
            isLandscape: isLandscape,
          );
        }
      }),
    );
  }
}

// ── Overview KPI Grid ─────────────────────────────────────────────────────────
class _OverviewKpiGrid extends StatelessWidget {
  final BusinessReportController reportController;
  final bool isDark;
  final bool isLandscape;

  const _OverviewKpiGrid({
    required this.reportController,
    required this.isDark,
    required this.isLandscape,
  });

  @override
  Widget build(BuildContext context) {
    double discount        = 0;
    double couponDiscount  = 0;
    double campaignDiscount= 0;
    double totalExpense    = 0;
    double netProfit       = 0;
    double taxCollected    = 0;

    reportController.businessReportOverviewModel?.content?.amounts
        ?.forEach((element) {
      discount         += (element.discountByProvider ?? 0);
      couponDiscount   += (element.couponDiscountByProvider ?? 0);
      campaignDiscount += (element.campaignDiscountByProvider ?? 0);
      totalExpense      = discount + campaignDiscount + couponDiscount;
      netProfit        += (element.providerEarning ?? 0);
      taxCollected     += (element.serviceTax ?? 0);
    });

    final double netRevenue = netProfit - totalExpense;

    if (isLandscape) {
      return Row(
        children: [
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'net_profit',
              amount: netRevenue.toString(),
              accentColor: D360Colors.brandBlue,
              bgColor: D360Colors.blue50,
              icon: Icons.account_balance_wallet_rounded,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'total_expense',
              amount: totalExpense.toString(),
              accentColor: D360Colors.error,
              bgColor: D360Colors.softRoseBg,
              icon: Icons.pie_chart_rounded,
              sub1Label: 'normal',
              sub1Amount: discount.toString(),
              sub2Label: 'coupon',
              sub2Amount: couponDiscount.toString(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'total_tax_calculated',
              amount: taxCollected.toString(),
              accentColor: D360Colors.warning,
              bgColor: D360Colors.softAmberBg,
              icon: Icons.receipt_rounded,
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        // Primary Net Revenue Card (Full width hero)
        _KpiHeroTile(
          isDark: isDark,
          title: 'net_profit',
          amount: netRevenue.toString(),
          accentColor: D360Colors.brandBlue,
          gradient: D360Colors.heroGradient,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'total_expense',
                amount: totalExpense.toString(),
                accentColor: D360Colors.error,
                bgColor: D360Colors.softRoseBg,
                icon: Icons.trending_down_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'total_tax_calculated',
                amount: taxCollected.toString(),
                accentColor: D360Colors.warning,
                bgColor: D360Colors.softAmberBg,
                icon: Icons.receipt_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Earning KPI Grid ──────────────────────────────────────────────────────────
class _EarningKpiGrid extends StatelessWidget {
  final BusinessReportController reportController;
  final bool isDark;
  final bool isLandscape;

  const _EarningKpiGrid({
    required this.reportController,
    required this.isDark,
    required this.isLandscape,
  });

  @override
  Widget build(BuildContext context) {
    double netProfit    = 0;
    double totalEarning = 0;
    double totalExpense = 0;

    if (reportController.businessReportEarningModel != null) {
      ChartData data =
          reportController.businessReportEarningModel!.content!.chartData!;
      for (int i = 0; i < data.timeline!.length; i++) {
        netProfit    += data.netProfit![i];
        totalEarning += data.totalEarning![i];
        totalExpense += data.totalExpense![i];
      }
      netProfit = totalEarning - totalExpense;
    }

    return Row(
      children: [
        Expanded(
          child: _KpiTile(
            isDark: isDark,
            title: 'net_profit',
            amount: netProfit.toString(),
            accentColor: D360Colors.success,
            bgColor: D360Colors.softEmeraldBg,
            icon: Icons.trending_up_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _KpiTile(
            isDark: isDark,
            title: 'total_earning',
            amount: totalEarning.toString(),
            accentColor: D360Colors.brandBlue,
            bgColor: D360Colors.blue50,
            icon: Icons.payments_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _KpiTile(
            isDark: isDark,
            title: 'total_expense',
            amount: totalExpense.toString(),
            accentColor: D360Colors.error,
            bgColor: D360Colors.softRoseBg,
            icon: Icons.shopping_bag_rounded,
          ),
        ),
      ],
    );
  }
}

// ── Expense KPI Grid ──────────────────────────────────────────────────────────
class _ExpenseKpiGrid extends StatelessWidget {
  final BusinessReportController reportController;
  final bool isDark;
  final bool isLandscape;

  const _ExpenseKpiGrid({
    required this.reportController,
    required this.isDark,
    required this.isLandscape,
  });

  @override
  Widget build(BuildContext context) {
    final totalExpense = reportController
            .businessReportExpenseModel?.content?.totalPromotionalCost?.totalExpense
            .toString() ??
        '0';
    final discount = reportController
            .businessReportExpenseModel?.content?.totalPromotionalCost?.discount
            .toString() ??
        '0';
    final campaign = reportController
            .businessReportExpenseModel?.content?.totalPromotionalCost?.campaign
            .toString() ??
        '0';
    final coupon = reportController
            .businessReportExpenseModel?.content?.totalPromotionalCost?.coupon
            .toString() ??
        '0';

    if (isLandscape) {
      return Row(
        children: [
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'total_expense',
              amount: totalExpense,
              accentColor: D360Colors.error,
              bgColor: D360Colors.softRoseBg,
              icon: Icons.pie_chart_rounded,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'normal_discount',
              amount: discount,
              accentColor: D360Colors.brandBlue,
              bgColor: D360Colors.blue50,
              icon: Icons.local_offer_rounded,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'campaign_discount',
              amount: campaign,
              accentColor: D360Colors.warning,
              bgColor: D360Colors.softAmberBg,
              icon: Icons.campaign_rounded,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _KpiTile(
              isDark: isDark,
              title: 'coupon_discount',
              amount: coupon,
              accentColor: const Color(0xFF7C3AED),
              bgColor: const Color(0xFFF3E8FF),
              icon: Icons.confirmation_number_rounded,
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'total_expense',
                amount: totalExpense,
                accentColor: D360Colors.error,
                bgColor: D360Colors.softRoseBg,
                icon: Icons.pie_chart_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'normal_discount',
                amount: discount,
                accentColor: D360Colors.brandBlue,
                bgColor: D360Colors.blue50,
                icon: Icons.local_offer_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'campaign_discount',
                amount: campaign,
                accentColor: D360Colors.warning,
                bgColor: D360Colors.softAmberBg,
                icon: Icons.campaign_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiTile(
                isDark: isDark,
                title: 'coupon_discount',
                amount: coupon,
                accentColor: const Color(0xFF7C3AED),
                bgColor: const Color(0xFFF3E8FF),
                icon: Icons.confirmation_number_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Hero KPI Tile ─────────────────────────────────────────────────────────────
class _KpiHeroTile extends StatelessWidget {
  final bool isDark;
  final String title;
  final String amount;
  final Color accentColor;
  final Gradient gradient;

  const _KpiHeroTile({
    required this.isDark,
    required this.title,
    required this.amount,
    required this.accentColor,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final double? parsed = double.tryParse(amount);
    final String formatted = PriceConverter.convertPrice(parsed);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: ucHeroShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.trTitle,
                  style: d360Caption.copyWith(
                    color: Colors.white.withValues(alpha: 0.75),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    formatted,
                    style: d360Display.copyWith(
                      color: Colors.white,
                      fontSize: 26,
                      letterSpacing: -0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.trending_up_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Standard KPI Tile ─────────────────────────────────────────────────────────
class _KpiTile extends StatelessWidget {
  final bool isDark;
  final String title;
  final String amount;
  final Color accentColor;
  final Color bgColor;
  final IconData icon;
  final String? sub1Label;
  final String? sub1Amount;
  final String? sub2Label;
  final String? sub2Amount;

  const _KpiTile({
    required this.isDark,
    required this.title,
    required this.amount,
    required this.accentColor,
    required this.bgColor,
    required this.icon,
    this.sub1Label,
    this.sub1Amount,
    this.sub2Label,
    this.sub2Amount,
  });

  @override
  Widget build(BuildContext context) {
    final double? parsed = double.tryParse(amount);
    final String formatted = PriceConverter.convertPrice(parsed);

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isDark ? D360Colors.darkSurfaceVariant : bgColor,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 18, color: accentColor),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatted,
              style: d360H2.copyWith(
                color: isDark
                    ? D360Colors.textPrimaryDark
                    : D360Colors.textPrimaryLight,
                fontSize: 16,
                letterSpacing: -0.3,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title.trTitle,
            style: d360Caption.copyWith(
              color: isDark
                  ? D360Colors.textSecondaryDark
                  : D360Colors.textSecondaryLight,
              fontSize: 10.5,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
