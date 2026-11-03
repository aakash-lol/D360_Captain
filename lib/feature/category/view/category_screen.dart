import 'package:d360captain/feature/tutorial/controller/tutorial_controller.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:showcaseview/showcaseview.dart';

/// Premium Urban Company Partner Services Hub Screen.
/// Built with Hero Header Banner, horizontal category chips, search bar,
/// service thumbnail cards, active subscription toggles, and zero overflow.
class AllServicesScreen extends StatefulWidget {
  final bool isTutorialActive;
  final bool fromSetup;
  const AllServicesScreen(
      {super.key, required this.isTutorialActive, this.fromSetup = false});

  @override
  State<AllServicesScreen> createState() => _AllServicesScreenState();
}

class _AllServicesScreenState extends State<AllServicesScreen> {
  final GlobalKey subscribeKey = GlobalKey();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    ServiceCategoryController controller = Get.find();
    controller.getCategoryList(shouldUpdate: false, reloadSubcategory: true);

    if (widget.isTutorialActive) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => ShowCaseWidget.of(context).startShowCase([subscribeKey]));
      Get.find<TutorialController>()
          .updateTutorial(key: AppConstants.serviceSubscriptionTutorialKey);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor:
          isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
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
          'available_services'.trTitle,
          style: robotoBold.copyWith(
            fontSize: 18,
            color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.analytics_rounded,
              size: 22,
              color: isDark ? Colors.white : D360Colors.ucBlack,
            ),
            onPressed: () => Get.to(() => const ReportNavigationView()),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
          ),
        ),
      ),
      body: GetBuilder<ServiceCategoryController>(
        builder: (categoryController) {
          if (categoryController.serviceCategoryList == null) {
            return const CategorySubcategoryShimmer();
          }

          final categories = categoryController.serviceCategoryList ?? [];

          if (categories.isEmpty) {
            return Center(
              child: NoDataScreen(
                showCaseKey: subscribeKey,
                text: 'no_available_service'.trTitle,
                type: NoDataType.service,
              ),
            );
          }

          final selectedIndex = categoryController.selectedCategory;
          final currentCategory =
              selectedIndex < categories.length ? categories[selectedIndex] : null;

          final allSubcategories = categoryController.serviceSubCategoryList;
          final filteredSubcategories = _searchQuery.isEmpty
              ? allSubcategories
              : allSubcategories.where((sub) {
                  final name = sub.name?.toLowerCase() ?? '';
                  final desc = sub.description?.toLowerCase() ?? '';
                  return name.contains(_searchQuery.toLowerCase()) ||
                      desc.contains(_searchQuery.toLowerCase());
                }).toList();

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ── Sliver for all fixed header content ──────────────────
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
              // ── Premium Hero Header Banner ──────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [D360Colors.brandBlue, D360Colors.blue800],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: ucHeroShadow,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.grid_view_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'partner_services_hub'.trTitle,
                              style: robotoBold.copyWith(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'browse_and_subscribe_categories'.trTitle,
                              style: ucCaption.copyWith(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: D360Colors.emeraldText.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${categories.length} ${'categories'.trTitle}',
                          style: ucCaption.copyWith(
                            fontSize: 11,
                            color: D360Colors.emeraldText,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
                    if (widget.fromSetup)
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark
                              ? D360Colors.darkSurfaceVariant
                              : D360Colors.softEmeraldBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark
                                ? D360Colors.cardBorderDark
                                : D360Colors.emeraldText.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: isDark ? Colors.white : D360Colors.emeraldText,
                              size: 18,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'subscribe_services_setup_hint'.trTitle,
                                style: robotoRegular.copyWith(
                                  color: isDark
                                      ? D360Colors.textPrimaryDark
                                      : D360Colors.emeraldText,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark ? D360Colors.darkCard : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark
                                ? D360Colors.cardBorderDark
                                : D360Colors.cardBorder,
                          ),
                          boxShadow: isDark ? null : ucCardShadow,
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (val) {
                            setState(() {
                              _searchQuery = val;
                            });
                          },
                          style: robotoRegular.copyWith(
                            fontSize: 14,
                            color: isDark
                                ? D360Colors.textPrimaryDark
                                : D360Colors.textPrimaryLight,
                          ),
                          decoration: InputDecoration(
                            hintText: 'search_services_or_categories'.trTitle,
                            hintStyle: robotoRegular.copyWith(
                              fontSize: 13,
                              color: isDark
                                  ? D360Colors.textSecondaryDark
                                  : D360Colors.textSecondaryLight,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              size: 20,
                              color: isDark
                                  ? D360Colors.textSecondaryDark
                                  : D360Colors.textSecondaryLight,
                            ),
                            suffixIcon: _searchQuery.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear_rounded, size: 18),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() {
                                        _searchQuery = '';
                                      });
                                    },
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final cat = categories[index];
                          final isSelected = index == selectedIndex;

                          return GestureDetector(
                            onTap: () {
                              categoryController.changeCategory(index);
                              categoryController.getSubCategoryList(
                                  offset: 1, isFromPagination: false);
                            },
                            child: Container(
                              width: 72,
                              margin: const EdgeInsets.only(right: 12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? (isDark
                                              ? D360Colors.darkSurfaceVariant
                                              : D360Colors.blue50)
                                          : (isDark
                                              ? D360Colors.darkCard
                                              : Colors.white),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isSelected
                                            ? D360Colors.brandBlue
                                            : (isDark
                                                ? D360Colors.cardBorderDark
                                                : D360Colors.cardBorder),
                                        width: isSelected ? 2.0 : 1.0,
                                      ),
                                      boxShadow: isSelected
                                          ? blueShadow
                                          : ucCardShadow,
                                    ),
                                    child: Center(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CustomImage(
                                          height: 34,
                                          width: 34,
                                          image: cat.imageFullPath ?? '',
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(
                                    width: 72,
                                    child: Text(
                                      (cat.name ?? '').trTitle,
                                      textAlign: TextAlign.center,
                                      style: robotoBold.copyWith(
                                        fontSize: 11,
                                        height: 1.2,
                                        color: isSelected
                                            ? D360Colors.brandBlue
                                            : (isDark
                                                ? D360Colors.textPrimaryDark
                                                : D360Colors.textPrimaryLight),
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (currentCategory != null)
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isDark ? D360Colors.darkCard : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark
                                  ? D360Colors.cardBorderDark
                                  : D360Colors.cardBorder,
                            ),
                          ),
                          child: Row(
                            children: [
                              if (currentCategory.imageFullPath != null &&
                                  currentCategory.imageFullPath!.isNotEmpty) ...[
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CustomImage(
                                    height: 34,
                                    width: 34,
                                    image: currentCategory.imageFullPath!,
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      (currentCategory.name ?? '').trTitle,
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
                                    const SizedBox(height: 2),
                                    Text(
                                      '${filteredSubcategories.length} ${'available_subcategories'.trTitle}',
                                      style: ucCaption.copyWith(
                                        fontSize: 12,
                                        color: isDark
                                            ? D360Colors.textSecondaryDark
                                            : D360Colors.textSecondaryLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              categoryController.isSubCategoryLoading
                  ? const SliverFillRemaining(
                      child: SubCategoryItemShimmer(),
                    )
                  : filteredSubcategories.isEmpty
                      ? SliverFillRemaining(
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.search_off_rounded,
                                  size: 48,
                                  color: isDark
                                      ? D360Colors.textSecondaryDark
                                      : D360Colors.textSecondaryLight,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'no_sub_category_found'.trTitle,
                                  style: robotoMedium.copyWith(
                                    fontSize: 14,
                                    color: isDark
                                        ? D360Colors.textSecondaryDark
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final sub = filteredSubcategories[index];
                                final bool isSubscribed = sub.isSubscribed == 1;
                                return _ServiceCardItem(
                                  subCategory: sub,
                                  isSubscribed: isSubscribed,
                                  isDark: isDark,
                                  onToggleSubscription: () {
                                    categoryController.changeSubscriptionStatus(
                                        sub.id!, index,
                                        fromPage: 'category');
                                  },
                                );
                              },
                              childCount: filteredSubcategories.length,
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

// ─── Individual Service Card Item Widget ──────────────────────────────────────
class _ServiceCardItem extends StatelessWidget {
  final ServiceSubCategoryModel subCategory;
  final bool isSubscribed;
  final bool isDark;
  final VoidCallback onToggleSubscription;

  const _ServiceCardItem({
    required this.subCategory,
    required this.isSubscribed,
    required this.isDark,
    required this.onToggleSubscription,
  });

  @override
  Widget build(BuildContext context) {
    final title = (subCategory.name ?? '').trTitle;
    final description = subCategory.description ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSubscribed
              ? (isDark
                  ? D360Colors.darkCompletedText.withValues(alpha: 0.4)
                  : D360Colors.emeraldText.withValues(alpha: 0.4))
              : (isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder),
          width: isSubscribed ? 1.5 : 1.0,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isDark
                    ? D360Colors.darkSurfaceVariant
                    : D360Colors.surfaceElevated,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CustomImage(
                  image: subCategory.imageFullPath ?? '',
                  height: 52,
                  width: 52,
                ),
              ),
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
                          title,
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
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isSubscribed
                              ? (isDark
                                  ? D360Colors.darkCompletedBg
                                  : D360Colors.softEmeraldBg)
                              : (isDark
                                  ? D360Colors.darkSurfaceVariant
                                  : D360Colors.backgroundGray),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isSubscribed
                              ? 'subscribed'.trTitle
                              : 'available'.trTitle,
                          style: ucCaption.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isSubscribed
                                ? (isDark
                                    ? D360Colors.darkCompletedText
                                    : D360Colors.emeraldText)
                                : (isDark
                                    ? D360Colors.textSecondaryDark
                                    : D360Colors.textSecondaryLight),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: ucCaption.copyWith(
                        fontSize: 12,
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.layers_outlined,
                            size: 14,
                            color: isDark
                                ? D360Colors.textSecondaryDark
                                : D360Colors.textSecondaryLight,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${subCategory.servicesCount ?? 0} ${'variants'.trTitle}',
                            style: ucLabelSm.copyWith(
                              fontSize: 11,
                              color: isDark
                                  ? D360Colors.textSecondaryDark
                                  : D360Colors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onToggleSubscription,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isSubscribed
                                  ? (isDark
                                      ? Colors.white.withValues(alpha: 0.1)
                                      : D360Colors.softRoseBg)
                                  : D360Colors.brandBlue,
                              borderRadius: BorderRadius.circular(8),
                              border: isSubscribed
                                  ? Border.all(
                                      color: isDark
                                          ? Colors.white30
                                          : Colors.red.withValues(alpha: 0.3))
                                  : null,
                            ),
                            child: Text(
                              isSubscribed
                                  ? 'unsubscribe'.trTitle
                                  : 'subscribe'.trTitle,
                              style: robotoBold.copyWith(
                                fontSize: 12,
                                color: isSubscribed
                                    ? (isDark
                                        ? Colors.white
                                        : Colors.red)
                                    : (isDark
                                        ? D360Colors.ucBlack
                                        : Colors.white),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
