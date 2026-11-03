import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.title,
    required this.selectedCategory,
    required this.image,
    required this.index,
  });
  final String title;
  final String image;
  final String selectedCategory;
  final int index;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceCategoryController>(
      builder: (ctrl) {
        final bool isSelected = selectedCategory == title;
        final bool isDark = Get.isDarkMode;
        final Color gold = Theme.of(context).primaryColor;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? D360Colors.darkCard : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(color: gold.withValues(alpha: isDark ? 0.40 : 0.25), width: 1.2)
                : null,
            boxShadow: isSelected && isDark
                ? [BoxShadow(color: gold.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 3))]
                : isSelected
                    ? [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 8, offset: const Offset(0, 2))]
                    : null,
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? gold.withValues(alpha: isDark ? 0.18 : 0.12)
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.06)
                          : Colors.black.withValues(alpha: 0.04)),
                  border: isSelected
                      ? Border.all(color: gold.withValues(alpha: 0.35), width: 1.5)
                      : null,
                ),
                padding: const EdgeInsets.all(9),
                child: CustomImage(height: 26, width: 26, image: image),
              ),
              const SizedBox(height: 6),
              // Label
              SizedBox(
                width: 82,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: robotoMedium.copyWith(
                    fontSize: Dimensions.fontSizeSmall - 1,
                    height: 1.3,
                    color: isSelected
                        ? gold
                        : Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .color!
                            .withValues(alpha: 0.55),
                  ),
                ),
              ),
              // Active indicator dot
              if (isSelected) ...[
                const SizedBox(height: 5),
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gold,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
