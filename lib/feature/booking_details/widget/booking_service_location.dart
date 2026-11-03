import 'package:d360captain/feature/booking_details/widget/update_service_location_widget.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class BookingServiceLocation extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  final RepeatBooking? nextBooking;
  final bool isSubBooking;
  final BookingEditType bookingEditType;
  const BookingServiceLocation({
    super.key,
    required this.bookingDetails,
    required this.isSubBooking,
    required this.bookingEditType,
    this.nextBooking,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingDetailsController>(builder: (bookingDetailsController) {
      var config = Get.find<SplashController>().configModel.content;
      var settingController = Get.find<BusinessSettingController>();
      final bool isDark = Get.isDarkMode;
      final Color primary = Theme.of(context).primaryColor;

      String? serviceLocation = nextBooking?.serviceLocation ?? bookingDetails.serviceLocation;
      bool isProviderLocation = serviceLocation == "provider";

      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeDefault,
          vertical: Dimensions.paddingSizeSmall,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
            width: 0.8,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black.withValues(alpha: 0.18) : const Color(0x0A000000),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Row ─────────────────────────────────────────────
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.location_on_rounded, size: 16, color: primary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'service_location'.trTitle,
                      style: robotoBold.copyWith(
                        fontSize: 14,
                        color: primary,
                      ),
                    ),
                  ),
                  if (config?.serviceAtProviderPlace == 1 &&
                      settingController.isActiveServiceInProviderLocation &&
                      settingController.isActiveServiceInCustomerLocation &&
                      (bookingDetails.bookingStatus == "accepted" ||
                          bookingDetails.bookingStatus == "ongoing"))
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => showCustomBottomSheet(
                        child: UpdateServiceLocationWidget(
                          nextBooking: nextBooking,
                          isSubBooking: isSubBooking,
                          bookingDetails: bookingDetails,
                          bookingEditType: bookingEditType,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: primary.withValues(alpha: 0.25), width: 0.8),
                          color: primary.withValues(alpha: 0.08),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.edit_rounded, color: primary, size: 13),
                            const SizedBox(width: 4),
                            Text(
                              'Edit',
                              style: robotoMedium.copyWith(fontSize: 11, color: primary),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 12),
              Divider(
                height: 1,
                color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
              ),
              const SizedBox(height: 12),

              // ── Location Type Banner ────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: primary.withValues(alpha: isDark ? 0.12 : 0.04),
                  border: Border.all(color: primary.withValues(alpha: 0.12), width: 0.8),
                ),
                child: Row(
                  children: [
                    Icon(
                      isProviderLocation ? Icons.storefront_rounded : Icons.home_rounded,
                      size: 18,
                      color: primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          text: isProviderLocation
                              ? "The customer will come to "
                              : "You need to go to ",
                          style: robotoRegular.copyWith(
                            fontSize: 12,
                            color: Theme.of(context).textTheme.bodyMedium!.color,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: isProviderLocation ? "Your Location" : "Customer Location",
                              style: robotoBold.copyWith(
                                fontSize: 12,
                                color: primary,
                              ),
                            ),
                            TextSpan(
                              text: isProviderLocation ? " for the service" : " to provide the service",
                              style: robotoRegular.copyWith(
                                fontSize: 12,
                                color: Theme.of(context).textTheme.bodyMedium!.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ── Address Text & Directions Button ─────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'service_address'.trTitle,
                          style: robotoRegular.copyWith(
                            fontSize: 11,
                            color: Theme.of(context).hintColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isProviderLocation
                              ? Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyAddress ??
                                  'Address Not Found'
                              : bookingDetails.serviceAddress?.address ??
                                  bookingDetails.subBooking?.serviceAddress?.address ??
                                  'Address Not Found',
                          style: robotoMedium.copyWith(
                            fontSize: 13,
                            color: Theme.of(context).textTheme.bodyLarge!.color,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  if (!isProviderLocation) ...[
                    const SizedBox(width: 10),
                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () async {
                        _checkPermission(() async {
                          if (bookingDetails.serviceAddress != null ||
                              bookingDetails.subBooking?.serviceAddress != null) {
                            showCustomDialog(child: const CustomLoader());
                            await Geolocator.getCurrentPosition().then((position) {
                              MapUtils.openMap(
                                bookingDetails.serviceAddress?.lat ??
                                    bookingDetails.subBooking?.serviceAddress?.lat ??
                                    23.8103,
                                bookingDetails.serviceAddress?.lon ??
                                    bookingDetails.subBooking?.serviceAddress?.lon ??
                                    90.4125,
                                position.latitude,
                                position.longitude,
                              );
                            });
                            Get.back();
                          } else {
                            showCustomSnackBar("service_address_not_found".tr);
                          }
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: primary.withValues(alpha: 0.12),
                          border: Border.all(color: primary.withValues(alpha: 0.3), width: 0.8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.near_me_rounded, color: primary, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              'directions'.trTitle,
                              style: robotoMedium.copyWith(
                                fontSize: 11,
                                color: primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  void _checkPermission(Function onTap) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      showCustomSnackBar('you_have_to_allow'.tr, type: ToasterMessageType.info);
    } else if (permission == LocationPermission.deniedForever) {
      showCustomDialog(child: const PermissionDialog(), barrierDismissible: true);
    } else {
      onTap();
    }
  }
}

class MapUtils {
  MapUtils._();

  static Future<void> openMap(
      double destinationLatitude, double destinationLongitude, double userLatitude, double userLongitude) async {
    String googleUrl = 'https://www.google.com/maps/dir/?api=1&origin=$userLatitude,$userLongitude'
        '&destination=$destinationLatitude,$destinationLongitude&mode=d';
    if (await canLaunchUrl(Uri.parse(googleUrl))) {
      await launchUrl(Uri.parse(googleUrl), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open the map.';
    }
  }
}


