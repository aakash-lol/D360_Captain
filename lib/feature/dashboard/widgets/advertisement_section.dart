import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart' as pk_shimmer;
import 'package:d360captain/common/widgets/uc_section_header.dart';
import 'package:d360captain/common/widgets/uc_status_chip.dart';
import 'package:d360captain/feature/advertisement/view/advertisement_list_screen.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';

class AdvertisementSection extends StatelessWidget {
  const AdvertisementSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return GetBuilder<AdvertisementController>(
      builder: (adCtrl) {
        // 1. Loading State Shimmer
        if (adCtrl.advertisementDataList == null) {
          return _buildAdvertisementShimmer(isDark);
        }

        final ads = adCtrl.advertisementDataList!;

        // 2. Active Advertisements Available
        if (ads.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: UcSectionHeader(
                  title: 'advertisements',
                  actionLabel: 'view_all',
                  onAction: () => Get.to(() => const AdvertisementListScreen(isDataAvailable: true)),
                ),
              ),
              const SizedBox(height: 12),
              // Task 6: Cards now use AspectRatio internally, no fixed height needed.
              SizedBox(
                height: 208,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: ads.length,
                  itemBuilder: (context, index) {
                    final ad = ads[index];
                    return _buildAdvertisementCard(context, ad, isDark);
                  },
                ),
              ),
            ],
          );
        }

        // 3. Empty State / Create Ads CTA
        return _buildCreateAdsCtaCard(context, isDark);
      },
    );
  }

  Widget _buildAdvertisementCard(BuildContext context, AdvertisementData ad, bool isDark) {
    final title = ad.title?.isNotEmpty == true
        ? ad.title!
        : (ad.defaultTitle?.isNotEmpty == true ? ad.defaultTitle! : 'ad'.trTitle);
    final subtitle = ad.description?.isNotEmpty == true
        ? ad.description!
        : (ad.defaultDescription?.isNotEmpty == true ? ad.defaultDescription! : ad.type?.trTitle ?? '');
    final status = ad.status ?? 'pending';
    final imageUrl = ad.providerCoverImageFullPath?.isNotEmpty == true
        ? ad.providerCoverImageFullPath!
        : (ad.providerProfileImageFullPath?.isNotEmpty == true ? ad.providerProfileImageFullPath! : '');
    final startDate = ad.startDate != null ? DateConverter.stringToLocalDateOnly(ad.startDate!) : '';
    final endDate = ad.endDate != null ? DateConverter.stringToLocalDateOnly(ad.endDate!) : '';

    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Get.to(() => AdvertisementDetailsScreen(id: ad.id ?? '')),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Horizontal banner image (16:9) ──────────────────────────
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 7,
                  child: imageUrl.isNotEmpty
                      ? CustomImage(
                          image: imageUrl,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: isDark
                              ? D360Colors.darkSurfaceVariant
                              : D360Colors.surfaceElevated,
                          child: Center(
                            child: Icon(
                              ad.type == 'video_promotion'
                                  ? Icons.play_circle_fill_rounded
                                  : Icons.campaign_rounded,
                              color: D360Colors.blue600,
                              size: 32,
                            ),
                          ),
                        ),
                ),
              ),

              // ── Card content ────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: robotoBold.copyWith(
                              fontSize: 13,
                              color: isDark
                                  ? D360Colors.textPrimaryDark
                                  : D360Colors.textPrimaryLight,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        UcStatusChip(status: status),
                      ],
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: ucLabelSm.copyWith(
                          fontSize: 11,
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (startDate.isNotEmpty && endDate.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 11,
                            color: isDark
                                ? D360Colors.textSecondaryDark
                                : D360Colors.textSecondaryLight,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '$startDate – $endDate',
                              style: ucLabelSm.copyWith(
                                fontSize: 10,
                                color: isDark
                                    ? D360Colors.textSecondaryDark
                                    : D360Colors.textSecondaryLight,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreateAdsCtaCard(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E1A0E), const Color(0xFF2A2210)]
              : [const Color(0xFFFDF8EC), const Color(0xFFF5ECC8)],
        ),
        border: Border.all(
          color: D360Colors.goldDark.withValues(alpha: isDark ? 0.25 : 0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: D360Colors.goldDark.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: D360Colors.goldDark.withValues(alpha: 0.12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(Images.dashboardAdsIcon, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'want_to_get_highlighted'.tr,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeDefault,
                      color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'create_ads_to_reach_more_customers'.tr,
                    style: robotoRegular.copyWith(
                      fontSize: Dimensions.fontSizeSmall,
                      color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Get.find<BusinessSubscriptionController>()
                    .openTrialEndBottomSheet()
                    .then((isTrial) {
                  if (isTrial) {
                    if (Get.find<UserProfileController>()
                        .checkAvailableFeatureInSubscriptionPlan(featureType: 'advertisement')) {
                      Get.find<AdvertisementController>().resetAllValues();
                      Get.to(() => const CreateAdvertisementScreen(isEditScreen: false));
                    }
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeSmall + 2,
                  vertical: Dimensions.paddingSizeSmall,
                ),
                decoration: BoxDecoration(
                  gradient: D360Gradients.gold,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: D360Colors.goldGlow,
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  'create_ads'.tr,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvertisementShimmer(bool isDark) {
    final baseColor = isDark ? const Color(0xFF1F2937) : const Color(0xFFE2E8F0);
    final highlightColor = isDark ? const Color(0xFF374151) : const Color(0xFFF8FAFC);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: pk_shimmer.Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? D360Colors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
