import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/view/booking_report.dart';
import 'package:d360captain/feature/reporting/view/business_report.dart';
import 'package:d360captain/feature/reporting/view/transaction_report.dart';

/// D360 Analytics Hub — Premium Business Intelligence Dashboard Entry Screen
///
/// Design Philosophy (Stripe/Linear Analytics inspired):
///   • First 5 seconds: Partner sees net earnings, booking conversion rate,
///     and active financial position — all above the fold.
///   • Three premium report tiles below with clear descriptions.
///   • No decoration overload. Restrained use of color.
///   • Every number uses Inter tabular lining for vertical alignment.
class ReportNavigationView extends StatelessWidget {
  const ReportNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: isDark ? Colors.white : D360Colors.ucBlack,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'analytics_and_reports'.trTitle,
          style: d360H2.copyWith(
            color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 1. Business Intelligence Hero Card ─────────────────────────
            GetBuilder<DashboardController>(builder: (dashCtrl) {
              final overview    = dashCtrl.dashboardTopCards;
              final totalEarning = PriceConverter.convertPrice(
                  overview?.totalEarning?.toDouble() ?? 0);
              final totalBookings = overview?.totalBookingServed ?? 0;
              final totalServices = overview?.totalSubscribedServices ?? 0;

              if (overview == null) {
                return _AnalyticsHeroShimmer(isDark: isDark);
              }

              return _AnalyticsHeroCard(
                isDark: isDark,
                totalEarning: totalEarning,
                totalBookings: totalBookings,
                totalServices: totalServices,
              );
            }),

            const SizedBox(height: 28),

            // ── 2. Report Modules — Section Header ─────────────────────────
            Row(
              children: [
                Container(
                  width: 3,
                  height: 14,
                  decoration: BoxDecoration(
                    color: D360Colors.brandBlue,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'choose_report_type'.trTitle.toUpperCase(),
                  style: d360SectionHeader.copyWith(
                    color: isDark
                        ? D360Colors.textSecondaryDark
                        : D360Colors.textSecondaryLight,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // ── Business Report Tile ────────────────────────────────────────
            _ReportModuleTile(
              gradientColors: [D360Colors.brandBlue, D360Colors.blue800],
              icon: Icons.pie_chart_rounded,
              tag: 'earnings_&_expenses',
              title: 'business_report',
              description: 'net_profit_total_earnings_expense_breakdown_and_revenue_analytics',
              isDark: isDark,
              onTap: () {
                Get.find<BusinessReportController>().resetValue();
                Get.to(() => const BusinessReport());
              },
            ),

            const SizedBox(height: 12),

            // ── Booking Report Tile ─────────────────────────────────────────
            _ReportModuleTile(
              gradientColors: [const Color(0xFFD97706), const Color(0xFF92400E)],
              icon: Icons.calendar_month_rounded,
              tag: 'booking_analytics',
              title: 'booking_report',
              description: 'completed_ongoing_cancelled_bookings_with_amount_breakdown',
              isDark: isDark,
              onTap: () {
                Get.find<BookingReportController>().resetValue();
                Get.to(() => const BookingReport());
              },
            ),

            const SizedBox(height: 12),

            // ── Transaction Report Tile ─────────────────────────────────────
            GetBuilder<TransactionReportController>(builder: (controller) {
              return _ReportModuleTile(
                gradientColors: [const Color(0xFF059669), const Color(0xFF065F46)],
                icon: Icons.account_balance_wallet_rounded,
                tag: 'financial_ledger',
                title: 'transactions_report',
                description: 'withdrawal_history_credit_debit_transactions_account_balance',
                isDark: isDark,
                onTap: () {
                  controller.resetFilterValue();
                  Get.to(() => const TransactionReport());
                },
              );
            }),

            const SizedBox(height: 28),

            // ── 3. Quick Insights Row ───────────────────────────────────────
            GetBuilder<DashboardController>(builder: (dashCtrl) {
              final overview = dashCtrl.dashboardTopCards;
              if (overview == null) return const SizedBox();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 14,
                        decoration: BoxDecoration(
                          color: D360Colors.success,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'quick_insights'.trTitle.toUpperCase(),
                        style: d360SectionHeader.copyWith(
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickInsightCard(
                          isDark: isDark,
                          icon: Icons.trending_up_rounded,
                          iconBg: D360Colors.softEmeraldBg,
                          iconColor: D360Colors.success,
                          label: 'total_earned',
                          value: PriceConverter.convertPrice(
                              overview.totalEarning?.toDouble() ?? 0,
                              isShowLongPrice: false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickInsightCard(
                          isDark: isDark,
                          icon: Icons.check_circle_outline_rounded,
                          iconBg: D360Colors.completedBg,
                          iconColor: D360Colors.completedText,
                          label: 'jobs_completed',
                          value: '${overview.totalBookingServed ?? 0}',
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ── Analytics Hero Card ────────────────────────────────────────────────────────
class _AnalyticsHeroCard extends StatelessWidget {
  final bool isDark;
  final String totalEarning;
  final int totalBookings;
  final int totalServices;

  const _AnalyticsHeroCard({
    required this.isDark,
    required this.totalEarning,
    required this.totalBookings,
    required this.totalServices,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: D360Colors.heroGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: ucHeroShadow,
      ),
      child: Stack(
        children: [
          // Subtle pattern overlay
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.04),
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.03),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'business_performance'.trTitle,
                      style: d360Caption.copyWith(
                        color: Colors.white.withValues(alpha: 0.7),
                        letterSpacing: 0.8,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF34D399),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'live_data'.trTitle,
                            style: d360Caption.copyWith(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Primary metric — Net Total Earnings
                Text(
                  totalEarning,
                  style: d360Display.copyWith(
                    color: Colors.white,
                    fontSize: 30,
                    letterSpacing: -1.0,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'total_cumulative_earnings'.trTitle,
                  style: d360Caption.copyWith(
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                ),
                const SizedBox(height: 18),

                // Separator
                Container(
                  height: 1,
                  color: Colors.white.withValues(alpha: 0.12),
                ),
                const SizedBox(height: 14),

                // Secondary metrics
                Row(
                  children: [
                    _HeroStatPill(
                      icon: Icons.calendar_today_rounded,
                      value: '$totalBookings',
                      label: 'bookings_served',
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 1,
                      height: 28,
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                    const SizedBox(width: 16),
                    _HeroStatPill(
                      icon: Icons.layers_rounded,
                      value: '$totalServices',
                      label: 'subscribed_services',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroStatPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _HeroStatPill({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white.withValues(alpha: 0.7)),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: d360H3.copyWith(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
            Text(
              label.trTitle,
              style: d360Caption.copyWith(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Analytics Hero Shimmer ─────────────────────────────────────────────────────
class _AnalyticsHeroShimmer extends StatelessWidget {
  final bool isDark;
  const _AnalyticsHeroShimmer({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : D360Colors.blue50,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

// ── Premium Report Module Tile ─────────────────────────────────────────────────
/// Three-line format card inspired by Linear Analytics module cards:
///   Line 1: Tag (uppercase, secondary)
///   Line 2: Title (primary, Inter w700)
///   Line 3: Description (Inter w400, secondary)
class _ReportModuleTile extends StatelessWidget {
  final List<Color> gradientColors;
  final IconData icon;
  final String tag;
  final String title;
  final String description;
  final bool isDark;
  final VoidCallback onTap;

  const _ReportModuleTile({
    required this.gradientColors,
    required this.icon,
    required this.tag,
    required this.title,
    required this.description,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? D360Colors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
            ),
            boxShadow: isDark ? null : ucCardShadow,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Gradient Icon Container
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, size: 26, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tag.trTitle.toUpperCase(),
                        style: d360Caption.copyWith(
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        title.trTitle,
                        style: d360H3.copyWith(
                          color: isDark
                              ? D360Colors.textPrimaryDark
                              : D360Colors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        description.trTitle,
                        style: d360Caption.copyWith(
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                          height: 1.35,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: isDark
                      ? D360Colors.textSecondaryDark
                      : D360Colors.textSecondaryLight,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Quick Insight Card ─────────────────────────────────────────────────────────
class _QuickInsightCard extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;

  const _QuickInsightCard({
    required this.isDark,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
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
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? D360Colors.darkSurfaceVariant : iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: d360H3.copyWith(
                    color: isDark
                        ? D360Colors.textPrimaryDark
                        : D360Colors.textPrimaryLight,
                    fontSize: 15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  label.trTitle,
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
          ),
        ],
      ),
    );
  }
}
