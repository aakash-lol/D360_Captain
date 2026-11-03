
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';


class SignUpAppbar extends StatelessWidget implements PreferredSizeWidget{
  const SignUpAppbar({super.key});
  @override
  Size get preferredSize => const Size(double.maxFinite, kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      titleSpacing: 0,
      surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shadowColor: Colors.transparent,
      centerTitle: false,
      title: Text(
        'provider_registration'.tr,
        style: robotoBold.copyWith(
          fontSize: Dimensions.fontSizeLarge,
          color: Theme.of(context).primaryColorLight,
        ),
      ),
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).primaryColorLight, size: 20),
      ),
    );
  }
}
