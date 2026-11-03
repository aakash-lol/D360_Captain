import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:get/get.dart';

/// D360 Filter Tag Chip
/// Wrapped with Flexible + TextOverflow.ellipsis to guarantee 0 horizontal overflow.
class FilterRemoveItem extends StatelessWidget {
  final String title;
  final Function()? onTap;
  const FilterRemoveItem({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Container(
      constraints: const BoxConstraints(maxWidth: 220),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkSurfaceVariant : D360Colors.blue50,
        border: Border.all(
          color: isDark
              ? D360Colors.cardBorderDark
              : D360Colors.brandBlue.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.only(right: 8, top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              title,
              style: d360Caption.copyWith(
                color: isDark ? Colors.white : D360Colors.brandBlue,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10),
            child: Icon(
              Icons.close_rounded,
              size: 14,
              color: isDark ? Colors.white70 : D360Colors.brandBlue,
            ),
          ),
        ],
      ),
    );
  }
}