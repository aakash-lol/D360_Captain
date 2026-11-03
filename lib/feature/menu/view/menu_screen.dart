import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = Get.find<AuthController>().isLoggedIn();
    final bool isDark = Get.isDarkMode;

    // SVG icon paths
    const String _svg = 'assets/icons/actions/';

    final List<MenuModel> menuList = [
      MenuModel(svgIcon: '${_svg}profile.svg',      title: 'profile'.tr,               route: RouteHelper.getProfileRoute()),
      MenuModel(svgIcon: '${_svg}subscription.svg', title: 'mySubscription'.tr,         route: RouteHelper.getMySubscriptionRoute()),
      MenuModel(svgIcon: '${_svg}chat.svg',         title: 'chat'.tr,                   routeValidation: "chat", route: RouteHelper.getInboxScreenRoute()),
      MenuModel(svgIcon: '${_svg}settings.svg',     title: 'settings'.tr,               route: RouteHelper.getLanguageBottomSheet('menu')),
      MenuModel(svgIcon: '${_svg}payment.svg',      title: 'payment_information'.tr,    route: RouteHelper.getPaymentInformationRoute()),
      MenuModel(svgIcon: '${_svg}notification.svg', title: 'notification_channel'.tr,   route: RouteHelper.getNotificationScreen()),
      MenuModel(svgIcon: '${_svg}withdraw.svg',     title: 'withdraw_list'.tr,          route: RouteHelper.transactions),
      MenuModel(svgIcon: '${_svg}reports.svg',      title: 'reports'.tr,                routeValidation: "reports_&_analytics", route: RouteHelper.getReportingPageRoute('menu')),
      MenuModel(svgIcon: '${_svg}advertisement.svg',title: 'advertisements'.tr,         routeValidation: "advertisement", route: RouteHelper.getAdvertisementListScreen(
        count: Get.find<DashboardController>().additionalInfoCount?.advertisementCount ?? 0,
      )),
      MenuModel(svgIcon: '${_svg}business_plan.svg',title: 'business_plan'.tr,          route: RouteHelper.getBusinessPlanScreen()),
      MenuModel(svgIcon: '${_svg}help.svg',         title: 'help_&_support'.tr,         route: RouteHelper.getHelpAndSupportScreen()),

      // Dynamic HTML pages
      ...(Get.find<SplashController>().configModel.content!.businessPages ?? []).map((page) {
        String svg = page.pageKey == HtmlType.aboutUs.value
            ? '${_svg}about.svg'
            : page.pageKey == HtmlType.termsAndCondition.value
                ? '${_svg}terms.svg'
                : page.pageKey == HtmlType.privacyPolicy.value
                    ? '${_svg}privacy.svg'
                    : page.pageKey == HtmlType.cancellationPolicy.value
                        ? '${_svg}cancellation.svg'
                        : page.pageKey == HtmlType.refundPolicy.value
                            ? '${_svg}refund.svg'
                            : '${_svg}terms.svg';

        String pageTitle = page.pageKey == HtmlType.aboutUs.value
            ? 'about_us'.tr
            : page.pageKey == HtmlType.termsAndCondition.value
                ? 'terms_and_conditions'.tr
                : page.pageKey == HtmlType.privacyPolicy.value
                    ? 'privacy_policy'.tr
                    : page.pageKey == HtmlType.cancellationPolicy.value
                        ? 'cancellation_policy'.tr
                        : page.pageKey == HtmlType.refundPolicy.value
                            ? 'refund_policy'.tr
                            : page.title ?? '';

        return MenuModel(svgIcon: svg, title: pageTitle, route: RouteHelper.getHtmlRoute(page.pageKey!));
      }),

      MenuModel(
        svgIcon: '${_svg}logout.svg',
        title: isLoggedIn ? 'log_out'.tr : 'sign_in'.tr,
        route: RouteHelper.getSignInRoute("menu"),
        isLogout: true,
      ),
    ];

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.80),
      width: Dimensions.webMaxWidth,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        color: isDark ? D360Colors.darkCard : Colors.white,
        border: Border(
          top: BorderSide(color: D360Colors.goldDark.withValues(alpha: 0.15), width: 1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          const SizedBox(height: 10),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: D360Colors.goldDark.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),

          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context)
                          ? 8
                          : ResponsiveHelper.isTab(context)
                              ? 7
                              : 4,
                      mainAxisExtent: 100,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: menuList.length,
                    itemBuilder: (context, index) {
                      return MenuButton(
                        menu: menuList[index],
                        isLogout: menuList[index].isLogout,
                      );
                    },
                  ),

                  const SizedBox(height: Dimensions.paddingSizeDefault),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
