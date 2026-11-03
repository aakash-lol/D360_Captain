import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  final String? subtitle;
  final bool centerTitle;
  final Function()? onBackPressed;
  final Widget? actionWidget;
  final double? elevation;
  const CustomAppBar({super.key,required this.title,this.centerTitle= false,this.onBackPressed, this.actionWidget, this.subtitle, this.elevation});

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).primaryColor;
    final isDark = Get.isDarkMode;
    final titleColor = isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight;
    return AppBar(
      elevation: elevation ?? 0,
      titleSpacing: 0,
      surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shadowColor: Colors.transparent,
      centerTitle: centerTitle,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: D360Colors.goldTint10),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: robotoBold.copyWith(
              fontSize: Dimensions.fontSizeLarge,
              color: titleColor,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: robotoRegular.copyWith(
                fontSize: Dimensions.fontSizeSmall,
                color: isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight,
              ),
            ),
        ],
      ),
      leading: IconButton(
        onPressed: onBackPressed ?? () => Get.back(),
        icon: Icon(Icons.arrow_back_ios, color: gold, size: 20),
      ),
      actions: actionWidget != null ? [actionWidget!] : null,
    );
  }

  @override
  Size get preferredSize => const Size(double.maxFinite, 56);
}

