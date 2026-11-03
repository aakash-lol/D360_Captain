import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/feature/reporting/view/report_search_filter.dart';

/// D360 Premium Report AppBar
/// Replaces the old ReportAppBarView which used Theme.of(context).primaryColor
/// throughout. Now fully integrated with the D360 design system.
class ReportAppBarView extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool? centerTitle;
  final Function()? onPressed;
  final String fromPage;
  final bool isFiltered;

  const ReportAppBarView({
    super.key,
    this.title,
    this.centerTitle = false,
    this.onPressed,
    required this.fromPage,
    this.isFiltered = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return AppBar(
      elevation: 0,
      titleSpacing: 0,
      surfaceTintColor: Colors.transparent,
      backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
      centerTitle: centerTitle,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
        ),
      ),
      title: Text(
        title ?? '',
        style: d360H2.copyWith(
          color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
        ),
      ),
      leading: IconButton(
        onPressed: onPressed ?? () => Get.back(),
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: isDark ? Colors.white : D360Colors.ucBlack,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                onPressed: () => Get.to(() => ReportSearchFilter(fromPage: fromPage)),
                icon: Icon(
                  Icons.tune_rounded,
                  size: 22,
                  color: isFiltered
                      ? D360Colors.brandBlue
                      : (isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight),
                ),
              ),
              if (isFiltered)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: D360Colors.brandBlue,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size(double.maxFinite, 57);
}
