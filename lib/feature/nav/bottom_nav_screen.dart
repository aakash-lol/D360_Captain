import 'package:d360captain/feature/menu/view/more_tab_screen.dart';
import 'package:d360captain/feature/payement_information/controller/payment_info_controller.dart';
import 'package:d360captain/feature/wallet/view/wallet_screen.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BottomNavScreen extends StatefulWidget {
  final int pageIndex;
  final bool formTutorial;

  static Future<void> loadData({int pageIndex = 0}) async {
    if (Get.find<AuthController>().isDemoUser()) {
      Get.find<UserProfileController>().getProviderInfo(reload: true);
      Get.find<DashboardController>().getDashboardData(reload: true);
      Get.find<DashboardController>().getEarningData();
      return;
    }

    Get.find<DashboardController>().getDashboardData(reload: true);
    Get.find<DashboardController>().getEarningData();
    Get.find<AdvertisementController>().getAdvertisementList(
      'all',
      1,
      reload: true,
    );
    Get.find<UserProfileController>().getProviderInfo(reload: true);
    Get.find<ServiceCategoryController>().getCategoryList(
      shouldUpdate: true,
      reloadSubcategory: true,
    );
    Get.find<LocalizationController>().filterLanguage(shouldUpdate: false);
    Get.find<ConversationController>().getChannelList(1, type: "serviceman");
    Get.find<ConversationController>().getChannelList(1, type: "customer");
    Get.find<ServicemanSetupController>().getAllServicemanList(
      1,
      reload: true,
      status: 'all',
    );
    await Get.find<UserProfileController>().getProviderInfo(reload: true).then((
      isProviderModelAvailable,
    ) {
      Get.find<BusinessSubscriptionController>().getSubscriptionPackageList();
      if (pageIndex != 1) {
        Get.find<BusinessSubscriptionController>().openTrialEndBottomSheet();
      }
      Get.find<UserProfileController>().trialWidgetShow(route: "");
    });
    Get.find<AuthController>().updateToken();
    Get.find<PaymentInfoController>().getPaymentMethods(
      isUpdate: false,
      isReload: false,
    );
  }

  const BottomNavScreen({
    super.key,
    required this.pageIndex,
    this.formTutorial = false,
  });

  @override
  BottomNavScreenState createState() => BottomNavScreenState();
}

class BottomNavScreenState extends State<BottomNavScreen> {
  PageController? _pageController;
  int _pageIndex = 0;
  bool _canExit = GetPlatform.isWeb ? true : false;
  bool isTutorialActive = false;

  @override
  void initState() {
    super.initState();
    final bool tutorialCurrentStatus =
        Get.find<UserProfileController>()
            .providerModel
            ?.content
            ?.providerInfo
            ?.tutorialData?[AppConstants.serviceSubscriptionTutorialKey]
            ?.contains('0') ??
        true;

    isTutorialActive = widget.formTutorial && tutorialCurrentStatus;

    if (!isTutorialActive) {
      BottomNavScreen.loadData(pageIndex: widget.pageIndex);
    }
    _pageIndex = widget.pageIndex;
    _pageController = PageController(initialPage: widget.pageIndex);

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const DashBoardScreen(),
      const BookingRequestScreen(),
      ConversationListScreen(fromNotification: null),
      const WalletScreen(),
      const MoreTabScreen(),
    ];

    final bool isDark = Get.isDarkMode;

    return CustomPopScopeWidget(
      onPopInvoked: () {
        if (_pageIndex != 0) {
          _setPage(0);
        } else {
          if (_canExit) {
            SystemNavigator.pop();
          } else {
            showCustomSnackBar(
              'back_press_again_to_exit'.tr,
              type: ToasterMessageType.info,
            );
            _canExit = true;
            Timer(const Duration(seconds: 2), () => _canExit = false);
          }
        }
      },
      child: Scaffold(
        backgroundColor: isDark
            ? D360Colors.blackBase
            : D360Colors.backgroundGray,
        bottomNavigationBar: _UcBottomNavBar(
          currentIndex: _pageIndex,
          isDark: isDark,
          onTap: _setPage,
        ),
        body: IndexedStack(index: _pageIndex, children: screens),
        floatingActionButton:
            Get.find<SplashController>().configModel.content?.biddingStatus ==
                    1 &&
                Get.find<SplashController>().showCustomBookingButton
            ? Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Get.find<BusinessSubscriptionController>()
                      .openTrialEndBottomSheet()
                      .then((isTrial) {
                        if (isTrial &&
                            Get.find<UserProfileController>()
                                .checkAvailableFeatureInSubscriptionPlan(
                                  featureType: 'bidding',
                                )) {
                          Get.to(() => const CustomerRequestListScreen());
                        }
                      }),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark ? Colors.white : D360Colors.ucBlack,
                      boxShadow: ucHeroShadow,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      Images.createPostIconWithRedDot,
                      height: 32,
                      width: 32,
                      color: isDark ? D360Colors.ucBlack : Colors.white,
                    ),
                  ),
                ),
              )
            : null,
      ),
    );
  }

  void _setPage(int pageIndex) {
    setState(() {
      _pageIndex = pageIndex;
    });
    if (_pageController != null && _pageController!.hasClients) {
      _pageController!.animateToPage(
        pageIndex,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }
}

// ─── UC-Style 5-Tab Bottom Navigation Bar ─────────────────────────────────────
class _UcBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final bool isDark;
  final ValueChanged<int> onTap;

  const _UcBottomNavBar({
    required this.currentIndex,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
            width: 1.0,
          ),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              _NavItem(
                index: 0,
                currentIndex: currentIndex,
                svgPath: 'assets/icons/nav/home.svg',
                label: 'home',
                isDark: isDark,
                onTap: onTap,
              ),
              _NavItem(
                index: 1,
                currentIndex: currentIndex,
                svgPath: 'assets/icons/nav/bookings.svg',
                label: 'bookings',
                isDark: isDark,
                onTap: onTap,
              ),
              _ChatNavItem(
                index: 2,
                currentIndex: currentIndex,
                isDark: isDark,
                onTap: onTap,
              ),
              _NavItem(
                index: 3,
                currentIndex: currentIndex,
                svgPath: 'assets/icons/actions/withdraw.svg',
                label: 'wallet',
                isDark: isDark,
                onTap: onTap,
              ),
              _NavItem(
                index: 4,
                currentIndex: currentIndex,
                svgPath: 'assets/icons/actions/settings.svg',
                label: 'more',
                isDark: isDark,
                onTap: onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final String svgPath;
  final String label;
  final bool isDark;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.index,
    required this.currentIndex,
    required this.svgPath,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentIndex == index;
    final activeColor = isDark ? Colors.white : D360Colors.brandBlue;
    final inactiveColor = isDark
        ? D360Colors.textSecondaryDark
        : D360Colors.mediumGray;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTap(index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark
                            ? D360Colors.darkSurfaceVariant
                            : D360Colors.blue50)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  svgPath,
                  width: 22,
                  height: 22,
                  color: isSelected ? activeColor : inactiveColor,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label.tr,
                style: ucCaption.copyWith(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? activeColor : inactiveColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatNavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final bool isDark;
  final ValueChanged<int> onTap;

  const _ChatNavItem({
    required this.index,
    required this.currentIndex,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<ConversationController>(
        builder: (ctrl) {
          final isSelected = currentIndex == index;
          final activeColor = isDark ? Colors.white : D360Colors.brandBlue;
          final inactiveColor = isDark
              ? D360Colors.textSecondaryDark
              : D360Colors.mediumGray;

          int unread = 0;
          try {
            for (final ch in [
              ...(ctrl.servicemanChannelList ?? []),
              ...(ctrl.customerChannelList ?? []),
            ]) {
              unread += (ch.unreadMessageCount ?? 0) as int;
            }
          } catch (_) {}

          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => onTap(index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (isDark
                                ? D360Colors.darkSurfaceVariant
                                : D360Colors.blue50)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/nav/chat.svg',
                          width: 22,
                          height: 22,
                          color: isSelected ? activeColor : inactiveColor,
                        ),
                        if (unread > 0)
                          Positioned(
                            right: -6,
                            top: -4,
                            child: Container(
                              height: 16,
                              constraints: const BoxConstraints(minWidth: 16),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3,
                              ),
                              decoration: const BoxDecoration(
                                color: D360Colors.error,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  unread > 99 ? '99+' : '$unread',
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'chat'.tr,
                    style: ucCaption.copyWith(
                      fontSize: 10,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected ? activeColor : inactiveColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
