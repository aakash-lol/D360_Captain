import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class TopCardItem extends StatelessWidget {
  final Color cardColor;      // kept for API compat
  final String amount;
  final String title;
  final double? height;
  final String iconData;
  final Color? curveColor;    // kept for API compat
  final VoidCallback? onTap;

  const TopCardItem({
    super.key,
    this.curveColor,
    required this.amount,
    required this.title,
    required this.cardColor,
    this.height,
    required this.iconData,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final bgColor = isDark ? D360Colors.darkCard : Colors.white;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: height ?? 100),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
              width: 1.0,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2C2C2E) : const Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      iconData,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.insert_chart_outlined_rounded,
                        size: 16,
                        color: isDark ? Colors.white70 : D360Colors.ucBlack,
                      ),
                    ),
                  ),
                  if (onTap != null)
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  amount,
                  style: robotoBold.copyWith(
                    fontSize: 20,
                    color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: robotoRegular.copyWith(
                  fontSize: 12,
                  color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
