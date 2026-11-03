import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/common/widgets/uc_shimmer.dart';
import 'package:d360captain/common/widgets/uc_section_header.dart';
import 'package:d360captain/common/widgets/uc_stat_card.dart';
import 'package:d360captain/feature/transaction/view/withdraw_request_screen.dart';

/// UC-style Top Statistics Section on the Dashboard.
/// Shows 4 stat cards in a 2×2 grid layout with the user's balance.
class TopCardSection extends StatelessWidget {
  final JustTheController? toolTip;
  const TopCardSection({super.key, this.toolTip});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(builder: (profileCtrl) {
      final double receivable = double.tryParse(profileCtrl.providerModel
                  ?.content
                  ?.providerInfo
                  ?.owner
                  ?.account
                  ?.accountReceivable ??
              '0') ??
          0;
      final double payable = double.tryParse(profileCtrl.providerModel
                  ?.content
                  ?.providerInfo
                  ?.owner
                  ?.account
                  ?.accountPayable ??
              '0') ??
          0;
      final double withdrawable = (receivable > payable) ? (receivable - payable) : 0;

      return GetBuilder<DashboardController>(
        builder: (ctrl) => ctrl.dashboardTopCards == null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const UcStatCardShimmer(count: 4),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UcSectionHeader(title: "today's_overview"),
                    const SizedBox(height: 12),

                    // Row 1: Earnings + Services
                    Row(
                      children: [
                        Expanded(
                          child: UcStatCard(
                            value: PriceConverter.convertPrice(
                              ctrl.dashboardTopCards?.totalEarning ?? 0,
                              isShowLongPrice: false,
                            ),
                            label: 'total_earning',
                            icon: Icons.trending_up_rounded,
                            iconBgColor: D360Colors.softEmeraldBg,
                            iconColor: D360Colors.success,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: UcStatCard(
                            value: (ctrl.dashboardTopCards
                                        ?.totalSubscribedServices ??
                                    0)
                                .toString(),
                            label: 'subscribed_services',
                            icon: Icons.layers_rounded,
                            iconBgColor: D360Colors.ongoingBg,
                            iconColor: D360Colors.ongoingText,
                            onTap: () => Get.toNamed(RouteHelper.getMySubscriptionRoute()),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Row 2: Withdrawable + Bookings served
                    Row(
                      children: [
                        Expanded(
                          child: UcStatCard(
                            value: PriceConverter.convertPrice(
                              withdrawable,
                              isShowLongPrice: false,
                            ),
                            label: 'withdrawable_amount',
                            icon: Icons.account_balance_wallet_outlined,
                            iconBgColor: D360Colors.walletAccentSoft,
                            iconColor: D360Colors.walletAccent,
                            onTap: () => Get.to(
                                () => WithdrawRequestScreen(amount: withdrawable)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: UcStatCard(
                            value: (ctrl.dashboardTopCards?.totalBookingServed ??
                                    0)
                                .toString(),
                            label: 'total_booking_served',
                            icon: Icons.check_circle_outline_rounded,
                            iconBgColor: D360Colors.completedBg,
                            iconColor: D360Colors.completedText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      );
    });
  }
}
