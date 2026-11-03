import 'package:d360captain/feature/subscriptions/widget/subcategory/no_subscription_widget.dart';
import 'package:d360captain/feature/subscriptions/widget/subcategory/subscription_item_shimmer.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// Fully rebuilt My Subscriptions Screen using Urban Company Partner design language.
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  @override
  void initState() {
    super.initState();
    ServiceCategoryController controller = Get.find();
    controller.getCategoryList(shouldUpdate: false);
    controller.changeSubscriptionCategoryIndex(0, isUpdate: false);
    Get.find<SubcategorySubscriptionController>().getMySubscriptionData(1, false);
  }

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
          'mySubscription'.trTitle,
          style: robotoBold.copyWith(
            fontSize: 18,
            color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
            fontWeight: FontWeight.w700,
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
      body: GetBuilder<SubcategorySubscriptionController>(
        builder: (subController) {
          if (subController.isLoading) {
            return const SubscriptionItemShimmer();
          }

          final subscriptions = subController.subscriptionList;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ── Hero Banner ─────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: ucHeroShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'active_subscriptions'.trTitle.toUpperCase(),
                              style: ucCaption.copyWith(
                                fontSize: 11,
                                color: Colors.white70,
                                letterSpacing: 0.8,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: D360Colors.emeraldText.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.verified_rounded,
                                      size: 14, color: D360Colors.emeraldText),
                                  const SizedBox(width: 4),
                                  Text(
                                    'partner_active'.trTitle,
                                    style: ucCaption.copyWith(
                                      fontSize: 10,
                                      color: D360Colors.emeraldText,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              subscriptions.length.toString(),
                              style: robotoBold.copyWith(
                                fontSize: 32,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'services_enabled'.trTitle,
                              style: ucCaption.copyWith(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Get.to(() => const AllServicesScreen(
                                  isTutorialActive: false));
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.add_circle_outline_rounded,
                                    size: 18,
                                    color: D360Colors.ucBlack,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'browse_all_services'.trTitle,
                                    style: robotoBold.copyWith(
                                      fontSize: 13,
                                      color: D360Colors.ucBlack,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Subscriptions List ─────────────────────────────────────
              if (subscriptions.isEmpty)
                const SliverFillRemaining(
                  child: NoSubscriptionWidget(fromAll: true),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = subscriptions[index];
                        final sub = item.subCategory;
                        if (sub == null) return const SizedBox.shrink();

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark ? D360Colors.darkCard : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDark
                                  ? D360Colors.cardBorderDark
                                  : D360Colors.cardBorder,
                            ),
                            boxShadow: isDark ? null : ucCardShadow,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? D360Colors.darkSurfaceVariant
                                      : D360Colors.surfaceElevated,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CustomImage(
                                    image: sub.imageFullPath ?? '',
                                    height: 48,
                                    width: 48,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sub.name ?? '',
                                      style: robotoBold.copyWith(
                                        fontSize: 15,
                                        color: isDark
                                            ? D360Colors.textPrimaryDark
                                            : D360Colors.textPrimaryLight,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '${'subscribed'.trTitle} • Active',
                                      style: ucCaption.copyWith(
                                        fontSize: 12,
                                        color: D360Colors.emeraldText,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(
                                  Icons.cancel_outlined,
                                  size: 22,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () {
                                  Get.find<ServiceCategoryController>()
                                      .changeSubscriptionStatus(
                                          sub.id!, index,
                                          fromPage: 'subscription_list');
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: subscriptions.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
