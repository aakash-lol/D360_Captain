import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class ProfileCardItem extends StatelessWidget {
  final String leadingIcon;
  final bool? isDarkItem;
  final String title;
  final IconData? trailingIcon;

  const ProfileCardItem({
    super.key,
    this.trailingIcon = Icons.arrow_forward_ios_rounded,
    required this.title,
    required this.leadingIcon,
    this.isDarkItem = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 64,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? D360Colors.cardBorder : D360Colors.cardBorder,
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Center(
        child: ListTile(
          horizontalTitleGap: 12,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: Text(
            title.tr,
            style: robotoMedium.copyWith(
              fontSize: 14,
              color: isDark ? Colors.white : D360Colors.textPrimaryLight,
            ),
          ),
          trailing: Icon(
            trailingIcon,
            size: 14,
            color: D360Colors.blue600,
          ),
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: D360Colors.blue50,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              leadingIcon,
              height: 20,
              width: 20,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
