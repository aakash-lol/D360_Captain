import 'package:d360captain/utils/core_export.dart';
import 'package:get/get.dart';


class AddAdvertisementDialog extends StatelessWidget {
  const AddAdvertisementDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLandscape = MediaQuery.sizeOf(context).height < 500;

    return Dialog(
      backgroundColor: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
      insetPadding: EdgeInsets.symmetric(
        horizontal: 30,
        vertical: isLandscape ? 12 : 30,
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Padding(
        padding: EdgeInsets.all(isLandscape ? 12 : Dimensions.paddingSizeLarge),
        child: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.close, size: 18),
                  ),
                ),
                Image.asset(
                  Images.addAdvertisementDialogIcon,
                  height: isLandscape ? 56 : 100,
                  width: isLandscape ? 56 : 100,
                ),
                SizedBox(height: isLandscape ? 6 : Dimensions.paddingSizeDefault),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  child: Text(
                    'add_advertisement_dialog_title'.tr,
                    textAlign: TextAlign.center,
                    style: robotoBold.copyWith(
                      fontSize: isLandscape ? 15 : Dimensions.fontSizeLarge,
                    ),
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  child: Text(
                    'add_advertisement_dialog_description'.tr,
                    textAlign: TextAlign.center,
                    style: robotoRegular.copyWith(
                      fontSize: isLandscape ? 12 : Dimensions.fontSizeSmall,
                    ),
                  ),
                ),
                SizedBox(height: isLandscape ? 10 : Dimensions.paddingSizeDefault),

                Row(
                  children: [
                    Expanded(child: Container()),
                    Expanded(
                      flex: 2,
                      child: CustomButton(
                        btnTxt: 'create_ads'.tr,
                        onPressed: () {
                          Get.back();
                          Get.find<AdvertisementController>().resetAllValues();
                          Get.to(() => const CreateAdvertisementScreen(isEditScreen: false));
                        },
                      ),
                    ),
                    Expanded(child: Container()),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
