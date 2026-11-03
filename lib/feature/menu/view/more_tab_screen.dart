import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/common/widgets/uc_avatar.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// Premium "More" tab screen — replaces the old grid bottom sheet.
/// Organizes all features into categorized sections with clean list tiles.
class MoreTabScreen extends StatelessWidget {
  const MoreTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final int adCount = Get.find<DashboardController>()
            .additionalInfoCount
            ?.advertisementCount ??
        0;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: _MoreAppBar(isDark: isDark),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header Card
            _ProfileHeaderCard(),
            const SizedBox(height: 16),

            // Account Section
            _MenuSection(
              title: 'account',
              isDark: isDark,
              items: [
                _MenuItem(
                  icon: 'assets/icons/actions/profile.svg',
                  title: 'profile',
                  onTap: () => Get.toNamed(RouteHelper.getProfileRoute()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/payment.svg',
                  title: 'payment_information',
                  onTap: () => Get.toNamed(RouteHelper.getPaymentInformationRoute()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/withdraw.svg',
                  title: 'withdraw_list',
                  onTap: () => Get.toNamed(RouteHelper.getTransactionListRoute()),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Business Section
            _MenuSection(
              title: 'business',
              isDark: isDark,
              items: [
                _MenuItem(
                  icon: 'assets/icons/actions/subscription.svg',
                  title: 'my_services_and_subscriptions',
                  onTap: () => Get.to(() => const AllServicesScreen(isTutorialActive: false)),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/subscription.svg',
                  title: 'mySubscription',
                  onTap: () => Get.toNamed(RouteHelper.getMySubscriptionRoute()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/business_plan.svg',
                  title: 'business_plan',
                  onTap: () => Get.toNamed(RouteHelper.getBusinessPlanScreen()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/reports.svg',
                  title: 'reports',
                  onTap: () => Get.to(() => const ReportNavigationView()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/advertisement.svg',
                  title: 'advertisements',
                  onTap: () => Get.toNamed(RouteHelper.getAdvertisementListScreen(
                    count: adCount,
                  )),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Preferences Section
            _MenuSection(
              title: 'preferences',
              isDark: isDark,
              items: [
                _MenuItem(
                  icon: 'assets/icons/actions/notification.svg',
                  title: 'notification_channel',
                  onTap: () => Get.toNamed(RouteHelper.getNotificationScreen()),
                ),
                _MenuItem(
                  icon: 'assets/icons/actions/settings.svg',
                  title: 'language',
                  onTap: () => Get.toNamed(RouteHelper.getLanguageBottomSheet('menu')),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Support & Legal Section
            _MenuSection(
              title: 'support_and_legal',
              isDark: isDark,
              items: [
                _MenuItem(
                  icon: 'assets/icons/actions/help.svg',
                  title: 'help_&_support',
                  onTap: () => Get.toNamed(RouteHelper.getHelpAndSupportScreen()),
                ),
                ...(_getHtmlPageItems()),
              ],
            ),
            const SizedBox(height: 12),

            // Logout Button
            _LogoutCard(isDark: isDark),
            const SizedBox(height: 12),

// Delete Account Button — always visible
            _DeleteAccountCard(isDark: isDark),
            const SizedBox(height: 24),
            // D360 MANPOWER Shield Brand Footer
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.12), width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Image.asset(Images.logo, width: 56),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'D360 CAPTAIN',
                    style: robotoMedium.copyWith(
                      fontSize: 12,
                      letterSpacing: 1.2,
                      color: isDark
                          ? D360Colors.textSecondaryDark
                          : D360Colors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'v${AppConstants.appVersion}',
                    style: ucCaption.copyWith(
                      fontSize: 11,
                      color: isDark
                          ? D360Colors.textSecondaryDark.withValues(alpha: 0.7)
                          : D360Colors.textSecondaryLight.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  List<_MenuItem> _getHtmlPageItems() {
    try {
      final pages =
          Get.find<SplashController>().configModel.content?.businessPages ?? [];
      return pages.map((page) {
        String icon = 'assets/icons/actions/terms.svg';
        String title = page.title ?? '';

        if (page.pageKey == HtmlType.aboutUs.value) {
          icon = 'assets/icons/actions/about.svg';
          title = 'about_us';
        } else if (page.pageKey == HtmlType.termsAndCondition.value) {
          icon = 'assets/icons/actions/terms.svg';
          title = 'terms_and_conditions';
        } else if (page.pageKey == HtmlType.privacyPolicy.value) {
          icon = 'assets/icons/actions/privacy.svg';
          title = 'privacy_policy';
        } else if (page.pageKey == HtmlType.cancellationPolicy.value) {
          icon = 'assets/icons/actions/cancellation.svg';
          title = 'cancellation_policy';
        } else if (page.pageKey == HtmlType.refundPolicy.value) {
          icon = 'assets/icons/actions/refund.svg';
          title = 'refund_policy';
        }

        return _MenuItem(
          icon: icon,
          title: title,
          onTap: () => Get.toNamed(RouteHelper.getHtmlRoute(page.pageKey!)),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }
}

// ─── App Bar ───────────────────────────────────────────────────────────────────
class _MoreAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isDark;
  const _MoreAppBar({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 16,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
        ),
      ),
      title: Text(
        'more'.trTitle,
        style: robotoBold.copyWith(
          fontSize: 18,
          color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(57);
}

// ─── Profile Header Card ───────────────────────────────────────────────────────
class _ProfileHeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(builder: (ctrl) {
      final isDark = Get.isDarkMode;
      final name = ctrl.providerModel?.content?.providerInfo?.contactPersonName ?? '';
      final email = ctrl.providerModel?.content?.providerInfo?.contactPersonEmail ?? '';
      final phone = ctrl.providerModel?.content?.providerInfo?.contactPersonPhone ?? '';
      final imageUrl = ctrl.providerModel?.content?.providerInfo?.logoFullPath ?? '';
      final rating = ctrl.providerModel?.content?.providerInfo?.avgRating?.toString() ?? '0';

      return GestureDetector(
        onTap: () => Get.toNamed(RouteHelper.getProfileRoute()),
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? D360Colors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
            ),
            boxShadow: isDark ? null : ucCardShadow,
          ),
          child: Row(
            children: [
              UcAvatar(imageUrl: imageUrl, name: name, radius: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isNotEmpty ? name : 'provider'.trTitle,
                      style: robotoBold.copyWith(
                        fontSize: 16,
                        color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      email.isNotEmpty ? email : phone,
                      style: ucLabelSm.copyWith(
                        color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 14, color: Color(0xFFF59E0B)),
                        const SizedBox(width: 4),
                        Text(
                          rating,
                          style: ucCaption.copyWith(
                            color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
              ),
            ],
          ),
        ),
      );
    });
  }
}

// ─── Menu Section ─────────────────────────────────────────────────────────────
class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;
  final bool isDark;

  const _MenuSection({
    required this.title,
    required this.items,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            title.trTitle.toUpperCase(),
            style: ucCaption.copyWith(
              fontSize: 11,
              letterSpacing: 1.0,
              color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isDark ? D360Colors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
            ),
            boxShadow: isDark ? null : ucCardShadow,
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final isLast = i == items.length - 1;

              return Column(
                children: [
                  InkWell(
                    onTap: item.onTap,
                    borderRadius: BorderRadius.only(
                      topLeft: i == 0 ? const Radius.circular(16) : Radius.zero,
                      topRight: i == 0 ? const Radius.circular(16) : Radius.zero,
                      bottomLeft: isLast ? const Radius.circular(16) : Radius.zero,
                      bottomRight: isLast ? const Radius.circular(16) : Radius.zero,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 13),
                      child: Row(
                        children: [
                          _buildMenuIcon(item.icon, isDark),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item.title.trTitle,
                              style: robotoMedium.copyWith(
                                fontSize: 14,
                                color: isDark
                                    ? D360Colors.textPrimaryDark
                                    : D360Colors.textPrimaryLight,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: isDark
                                ? D360Colors.textSecondaryDark
                                : D360Colors.textSecondaryLight,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (!isLast)
                    Divider(
                      height: 1,
                      indent: 50,
                      color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuIcon(String iconPath, bool isDark) {
    if (iconPath.endsWith('.svg')) {
      return SvgPicture.asset(
        iconPath,
        width: 20,
        height: 20,
        color: isDark ? Colors.white70 : D360Colors.ucBlack,
      );
    }
    return Icon(
      Icons.widgets_outlined,
      size: 20,
      color: isDark ? Colors.white70 : D360Colors.ucBlack,
    );
  }
}

// ─── Logout Card ──────────────────────────────────────────────────────────────
class _LogoutCard extends StatelessWidget {
  final bool isDark;
  const _LogoutCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = Get.find<AuthController>().isLoggedIn();

    return GestureDetector(
      onTap: () {
        if (isLoggedIn) {
          Get.dialog(
            ConfirmationDialog(
              icon: Images.logout,
              title: 'are_you_sure_to_logout'.trTitle,
              description: 'are_you_sure_to_logout'.tr,
              onYesPressed: () async {
                await Get.find<AuthController>().clearSharedData();
                Get.offAllNamed(RouteHelper.getSignInRoute('menu'));
              },
            ),
            useSafeArea: false,
          );
        } else {
          Get.toNamed(RouteHelper.getSignInRoute('menu'));
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/actions/logout.svg',
                width: 20,
                height: 20,
                color: D360Colors.error,
              ),
              const SizedBox(width: 14),
              Text(
                isLoggedIn ? 'log_out'.trTitle : 'sign_in'.trTitle,
                style: robotoMedium.copyWith(
                  fontSize: 14,
                  color: D360Colors.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeleteAccountCard extends StatelessWidget {
  final bool isDark;

  const _DeleteAccountCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showCustomBottomSheet(
          child: const DeleteAccountBottomSheet(),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? D360Colors.cardBorderDark
                : D360Colors.cardBorder,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 13,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.delete_outline_rounded,
                size: 20,
                color: Colors.red,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'delete_account'.tr,
                  style: robotoMedium.copyWith(
                    fontSize: 14,
                    color: Colors.red,
                  ),
                ),
              ),
              // Icon(
              //   Icons.chevron_right_rounded,
              //   size: 18,
              //   color: isDark
              //       ? D360Colors.textSecondaryDark
              //       : D360Colors.textSecondaryLight,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Menu Item Model ──────────────────────────────────────────────────────────
class _MenuItem {
  final String icon;
  final String title;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}
