import 'package:d360captain/helper/extension_helper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';
import 'package:showcaseview/showcaseview.dart';

class SubCategoryView extends StatelessWidget {
  final List<ServiceSubCategoryModel> subCategoryList;
  final GlobalKey subscribeKey;
  const SubCategoryView({super.key, required this.subCategoryList, required this.subscribeKey});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color gold = Theme.of(context).primaryColor;

    if (subCategoryList.isEmpty && !Get.find<ServiceCategoryController>().isSubCategoryLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomShowCaseWidget(
              isActive: true,
              showcaseKey: subscribeKey,
              showArrow: false,
              child: const SizedBox(),
            ),
            SvgPicture.asset(
              'assets/icons/empty/no_services.svg',
              width: 64, height: 64,
              color: gold.withValues(alpha: 0.35),
            ),
            const SizedBox(height: 12),
            Text(
              'no_sub_category_found'.tr,
              style: robotoMedium.copyWith(
                fontSize: 15,
                color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    if (Get.find<ServiceCategoryController>().isSubCategoryLoading) {
      return const SubCategoryItemShimmer();
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: Get.find<ServiceCategoryController>().scrollController,
            itemCount: subCategoryList.length,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: 4, bottom: 12, right: 10, left: 4),
            itemBuilder: (context, index) {
              int totalService = 0;
              for (var e in subCategoryList[index].services!) {
                if (e.isActive == 1) totalService++;
              }
              final bool isSubscribed = subCategoryList[index].isSubscribed == 1;

              return GetBuilder<ServiceCategoryController>(
                builder: (allServiceController) {
                  return GestureDetector(
                    onTap: () => Get.to(ServicesScreen(
                      subcategoryModel: allServiceController.serviceSubCategoryList[index],
                      fromPage: 'category',
                      index: index,
                    )),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: isDark ? D360Colors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSubscribed
                              ? gold.withValues(alpha: isDark ? 0.35 : 0.22)
                              : (isDark
                                  ? Colors.white.withValues(alpha: 0.06)
                                  : Colors.black.withValues(alpha: 0.06)),
                          width: 1,
                        ),
                        boxShadow: isSubscribed
                            ? [
                                BoxShadow(
                                  color: gold.withValues(alpha: isDark ? 0.15 : 0.10),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                )
                              ]
                            : context.customThemeColors.cardShadow,
                      ),
                      child: Column(
                        children: [
                          // ── Top content ────────────────────────────────
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Thumbnail with gold ring if subscribed
                                Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: isSubscribed
                                            ? Border.all(color: gold.withValues(alpha: 0.50), width: 1.5)
                                            : null,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CustomImage(
                                          height: 70, width: 70,
                                          fit: BoxFit.cover,
                                          image: '${subCategoryList[index].imageFullPath}',
                                        ),
                                      ),
                                    ),
                                    if (isSubscribed)
                                      Positioned(
                                        right: 0, bottom: 0,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: D360Colors.goldDark,
                                          ),
                                          child: const Icon(Icons.check_rounded,
                                              size: 10, color: Colors.black),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              subCategoryList[index].name.toString(),
                                              style: robotoBold.copyWith(
                                                fontSize: Dimensions.fontSizeDefault,
                                                color: Theme.of(context).textTheme.bodyLarge!.color,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          // Arrow
                                          Icon(Icons.arrow_forward_ios_rounded,
                                              size: 12,
                                              color: gold.withValues(alpha: 0.6)),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        subCategoryList[index].description.toString(),
                                        style: robotoRegular.copyWith(
                                          fontSize: Dimensions.fontSizeSmall - 1,
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .color!
                                              .withValues(alpha: 0.50),
                                          height: 1.4,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── Divider ────────────────────────────────────
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Divider(
                              height: 1,
                              thickness: 0.5,
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.black.withValues(alpha: 0.07),
                            ),
                          ),

                          // ── Action row ─────────────────────────────────
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                            child: Row(
                              children: [
                                // Services count chip
                                GestureDetector(
                                  onTap: () => Get.to(ServicesScreen(
                                    subcategoryModel: allServiceController.serviceSubCategoryList[index],
                                    fromPage: 'category',
                                    index: index,
                                  )),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: gold.withValues(alpha: isDark ? 0.12 : 0.08),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: gold.withValues(alpha: isDark ? 0.25 : 0.18),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.grid_view_rounded,
                                            size: 12, color: gold.withValues(alpha: 0.85)),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${'services'.tr} ($totalService)',
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeSmall - 1,
                                            color: gold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                // Subscribe / Already Subscribed button
                                CustomShowCaseWidget(
                                  showcaseKey: subscribeKey,
                                  isActive: index == 0,
                                  child: GetBuilder<ServiceCategoryController>(
                                    builder: (allService) {
                                      return isSubscribed
                                          ? Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? Colors.green.withValues(alpha: 0.12)
                                                    : Colors.green.withValues(alpha: 0.08),
                                                borderRadius: BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: Colors.green.withValues(alpha: 0.35),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(Icons.check_circle_rounded,
                                                      size: 12,
                                                      color: Colors.green.shade400),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    'already_subscribed'.tr,
                                                    style: robotoMedium.copyWith(
                                                      fontSize: Dimensions.fontSizeSmall - 1,
                                                      color: Colors.green.shade400,
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            )
                                          : GestureDetector(
                                              onTap: () {
                                                Get.find<BusinessSubscriptionController>()
                                                    .openTrialEndBottomSheet()
                                                    .then((isTrail) {
                                                  if (isTrail) {
                                                    int? isSubscribed = subCategoryList[index].isSubscribed;
                                                    showCustomBottomSheet(
                                                      child: SubscribeUnsubscribeBottomSheet(
                                                        isSubscribe: isSubscribed == 1 ? false : true,
                                                        subCategoryModel: subCategoryList[index],
                                                        index: index,
                                                        fromPage: 'category',
                                                      ),
                                                    );
                                                  }
                                                });
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                                decoration: BoxDecoration(
                                                  gradient: D360Gradients.gold,
                                                  borderRadius: BorderRadius.circular(20),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: D360Colors.goldDark.withValues(alpha: 0.25),
                                                      blurRadius: 8,
                                                      offset: const Offset(0, 2),
                                                    ),
                                                  ],
                                                ),
                                                child: Text(
                                                  'subscribe'.tr,
                                                  style: robotoBold.copyWith(
                                                    fontSize: Dimensions.fontSizeSmall - 1,
                                                    color: Colors.black,
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        if (Get.find<ServiceCategoryController>().isPaginationLoading)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
              strokeWidth: 2,
            ),
          ),
      ],
    );
  }
}


class CustomShowCaseWidget extends StatelessWidget {
  final Widget child;
  final bool isActive;
  final bool showArrow;
  final GlobalKey? showcaseKey;
  const CustomShowCaseWidget({
    super.key,
    required this.child,
    required this.isActive,
    required this.showcaseKey,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return isActive && showcaseKey != null
        ? Showcase(
            showArrow: showArrow,
            key: showcaseKey!,
            descTextStyle: robotoRegular,
            descriptionPadding: EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeSmall,
                vertical: Dimensions.paddingSizeExtraSmall),
            tooltipBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
            tooltipPosition: TooltipPosition.top,
            tooltipActions: [
              TooltipActionButton(type: null, backgroundColor: Colors.transparent),
              TooltipActionButton(
                type: TooltipDefaultActionType.next,
                name: 'got_it'.tr.toUpperCase(),
                backgroundColor: Colors.transparent,
                textStyle: robotoBold.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontSize: Dimensions.fontSizeLarge),
              ),
              TooltipActionButton(type: null, backgroundColor: Colors.transparent),
            ],
            description: 'you_can_subscribe_to_your_preferred_service'.tr,
            child: child,
          )
        : child;
  }
}
