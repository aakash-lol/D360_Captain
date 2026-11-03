import 'package:d360captain/utils/core_export.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:d360captain/feature/auth/controller/sign_up_controller.dart';


class PickMapScreen extends StatefulWidget {
  final LatLng ? initialPosition;
  final String ? initialAddress;
  final Completer<GoogleMapController>? googleMapController;
  const PickMapScreen({super.key,  this.initialPosition, this.initialAddress, this.googleMapController});

  @override
  State<PickMapScreen> createState() => _PickMapScreenState();
}

class _PickMapScreenState extends State<PickMapScreen> {
  GoogleMapController? _mapController;
  CameraPosition? _cameraPosition;
  LatLng? _initialPosition;

  @override
  void initState() {
    super.initState();
    _initialPosition = widget.initialPosition ?? const LatLng(12.9716, 77.5946);

    if (kDebugMode) {
      print(_initialPosition);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(
        child: GetBuilder<LocationController>(builder: (locationController) {
          return Stack(children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _initialPosition!,
                zoom: 16,
              ),
              minMaxZoomPreference: const MinMaxZoomPreference(0, 16),
              onMapCreated: (GoogleMapController mapController) {
                Future.delayed(const Duration(milliseconds: 600)).then((value) {
                  _mapController = mapController;
                  Get.find<LocationController>().getCurrentLocation(
                    false,
                    mapController: mapController,
                    defaultLatLng: _initialPosition,
                  );
                });
              },
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              onCameraMove: (CameraPosition cameraPosition) {
                _cameraPosition = cameraPosition;
              },
              onCameraMoveStarted: () {
                locationController.disableButton();
              },
              onCameraIdle: () {
                final pos = _cameraPosition ?? (_initialPosition != null ? CameraPosition(target: _initialPosition!) : null);
                if (pos != null) {
                  Get.find<LocationController>().updatePosition(pos);
                }
              },
            ),

            Center(child: !locationController.loading ? Image.asset(Images.marker, height: 50, width: 50)
                : const CircularProgressIndicator()),

            Positioned(
              top: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall,
              child: InkWell(
                onTap: () => showCustomDialog(child: LocationSearchDialog(mapController: _mapController!), barrierDismissible: true),
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  decoration: BoxDecoration(
                      color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                  child: Row(children: [
                    Icon(Icons.location_on, size: 25, color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha:.6)),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Expanded(
                      child: Text(
                        locationController.pickAddress.address != "" ? (locationController.pickAddress.address ?? "") : widget.initialAddress ?? "",
                        style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge), maxLines: 1, overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Icon(Icons.search, size: 25, color: Theme.of(context).textTheme.bodyLarge!.color),
                  ]),
                ),
              ),
            ),

            Positioned(
              bottom: 80, right: Dimensions.paddingSizeSmall,
              child: FloatingActionButton(
                hoverColor: Colors.transparent,
                mini: true, backgroundColor:Theme.of(context).colorScheme.primary,
                onPressed: () => _checkPermission(() {
                  Get.find<LocationController>().getCurrentLocation(false, mapController: _mapController);
                }),
                child: Icon(Icons.my_location,
                    color: Theme.of(context).cardColor
                ),
              ),
            ),

            Positioned(
              bottom: 30.0, left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall,
              child: CustomButton(
                fontSize: Dimensions.fontSizeDefault,
                btnTxt:  'pick_address'.tr,
                onPressed: ( locationController.loading) ? null : () {
                  if(locationController.pickPosition.latitude != 0 && locationController.pickAddress.address != null && locationController.pickAddress.address!.isNotEmpty) {
                    // Write the picked address back to the registration form before navigating back.
                    // This handles the case where the user never moved the camera (onCameraIdle/updatePosition
                    // was never triggered), so the address from getCurrentLocation must be written here.
                    try {
                      final signUpController = Get.find<SignUpController>();
                      signUpController.setAddressControllerText(locationController.pickAddress.address ?? '');
                    } catch (_) {
                      // SignUpController not in scope (e.g. address update from profile) — safe to ignore.
                    }
                    Get.back();
                  }else {
                    showCustomSnackBar('pick_an_address'.tr,type : ToasterMessageType.info);
                  }
                },
              ),
            ),
          ]);
        })),
      ),
    );
  }

  void _checkPermission(Function onTap) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if(permission == LocationPermission.denied) {
      showCustomSnackBar('you_have_to_allow'.tr, type : ToasterMessageType.info);
    }else if(permission == LocationPermission.deniedForever) {
      showCustomDialog(child: const PermissionDialog(), barrierDismissible: true);
    }else {
      onTap();
    }
  }
}
