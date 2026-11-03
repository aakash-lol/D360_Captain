import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class MenuButton extends StatelessWidget {
  final MenuModel? menu;
  final bool? isLogout;
  const MenuButton({super.key, this.menu, this.isLogout});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final gold = Theme.of(context).primaryColor;
    final iconColor = (isLogout == true)
        ? Theme.of(context).colorScheme.error
        : gold;

    final bool hasSvg = menu?.svgIcon != null;

    return InkWell(
      onTap: () async {
        if (isLogout == true) {
          Get.back();
          if (Get.find<AuthController>().isLoggedIn()) {
            showCustomDialog(
              child: ConfirmationDialog(
                icon: Images.logout,
                title: 'are_you_sure_to_logout'.tr,
                onNoPressed: () => Get.back(),
                onYesPressed: () async {
                  await Get.find<AuthController>().clearSharedData();
                  Get.offAllNamed(
                    RouteHelper.getSignInRoute(RouteHelper.splash),
                  );
                },
                description: '',
              ),
              barrierDismissible: true,
              useSafeArea: true,
            );
          }
        } else if (menu!.route!.startsWith('http')) {
          if (await canLaunchUrl(Uri.parse(menu!.route!))) {
            launchUrl(Uri.parse(menu!.route!));
          }
        } else if (menu!.route!.contains('language')) {
          Get.back();
          showCustomBottomSheet(child: const SettingBottomSheet());
        } else {
          if (menu?.route == RouteHelper.businessPlan ||
              menu?.route == RouteHelper.profile ||
              menu?.route == RouteHelper.transactions ||
              menu!.route!.contains(RouteHelper.html) ||
              menu?.route == RouteHelper.mySubscription) {
            Get.offNamed(menu!.route!);
          } else {
            Get.find<BusinessSubscriptionController>()
                .openTrialEndBottomSheet()
                .then((isTrial) {
              if (isTrial) {
                if ((menu!.routeValidation != null &&
                        Get.find<UserProfileController>()
                            .checkAvailableFeatureInSubscriptionPlan(
                                featureType: menu!.routeValidation!)) ||
                    menu!.routeValidation == null) {
                  Get.offNamed(menu!.route!);
                }
              } else {
                Get.back();
              }
            });
          }
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Icon box ──────────────────────────────────────────────
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isDark
                    ? iconColor.withValues(alpha: 0.10)
                    : iconColor.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: iconColor.withValues(alpha: isDark ? 0.22 : 0.15),
                  width: 1,
                ),
              ),
              child: Center(
                child: hasSvg
                    ? SvgPicture.asset(
                        menu!.svgIcon!,
                        width: 24,
                        height: 24,
                        color: iconColor,
                      )
                    : Image.asset(
                        menu!.icon!,
                        width: 26,
                        height: 26,
                        fit: BoxFit.contain,
                      ),
              ),
            ),
            const SizedBox(height: 6),
            // ── Label ─────────────────────────────────────────────────
            Text(
              menu!.title!,
              style: robotoRegular.copyWith(
                fontSize: Dimensions.fontSizeExtraSmall + 1,
                height: 1.25,
                color: (isLogout == true)
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .color!
                        .withValues(alpha: 0.85),
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
