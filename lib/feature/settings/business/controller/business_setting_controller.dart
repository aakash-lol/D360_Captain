import 'dart:convert';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class BusinessSettingController extends GetxController implements GetxService {
  final BusinessSettingRepo businessSettingRepo;
  BusinessSettingController({required this.businessSettingRepo});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<BusinessSettings> _settingItem = [];
  List<BusinessSettings> get settingItem => _settingItem;

  List<String> daysList = [
    'saturday',
    "sunday",
    "monday",
    "tuesday",
    "wednesday",
    "thursday",
    "friday",
  ];
  List<bool> daysCheckList = [false, false, false, false, false, false, false];

  bool _serviceAvailabilitySettings = false;
  bool get serviceAvailabilitySettings => _serviceAvailabilitySettings;

  String? _serviceStartTime;
  String? get serviceStartTime => _serviceStartTime;
  set setServiceStartTime(String? time) => _serviceStartTime = time;

  bool _isActiveServiceInCustomerLocation = false;
  bool get isActiveServiceInCustomerLocation =>
      _isActiveServiceInCustomerLocation;
  bool _isActiveServiceInProviderLocation = false;
  bool get isActiveServiceInProviderLocation =>
      _isActiveServiceInProviderLocation;

  String? _serviceEndTime;
  String? get serviceEndTime => _serviceEndTime;
  set setServiceEndTime(String? time) => _serviceEndTime = time;

  BookingSettingResponseModel? _bookingSettingResponseModel;
  ServiceAvailabilityModel? _serviceAvailabilitySettingResponseModel;

  List<String> settings = [
    "provider_serviceman_can_cancel_booking",
    "provider_serviceman_can_edit_booking",
  ];

  Future<void> getBookingSettingsDataFromServer() async {
    Response response = await businessSettingRepo.getBookingSettingsFromServer(
      settings,
    );

    if (response.statusCode == 200) {
      _settingItem = [];
      _bookingSettingResponseModel = BookingSettingResponseModel.fromJson(
        response.body,
      );
      if (_bookingSettingResponseModel?.content != null &&
          _bookingSettingResponseModel?.content?.settingsList != null &&
          _bookingSettingResponseModel!.content!.settingsList!.isNotEmpty) {
        _bookingSettingResponseModel?.content?.settingsList?.forEach((element) {
          _settingItem.add(
            BusinessSettings(
              settingTitle:
                  element.keyName!.contains(
                    "provider_serviceman_can_cancel_booking",
                  )
                  ? "cancel_booking_request".tr
                  : element.keyName!.contains(
                      "provider_serviceman_can_edit_booking",
                    )
                  ? 'edit_booking_request'.tr
                  : element.keyName?.replaceAll('provider_', ''),
              settingsValue: element.mode == "live"
                  ? element.liveValues ?? 0
                  : element.testValues ?? 0,
              toolTipText:
                  element.keyName!.contains(
                    "provider_serviceman_can_cancel_booking",
                  )
                  ? "serviceman_booking_cancel_hint".tr
                  : element.keyName!.contains(
                      "provider_serviceman_can_edit_booking",
                    )
                  ? 'serviceman_can_edit_booking_hint'.tr
                  : element.keyName?.replaceAll('provider_', ''),
              toolTipController: JustTheController(),
              keyValue: element.keyName,
            ),
          );
        });
      } else {
        for (var element in settings) {
          _settingItem.add(
            BusinessSettings(
              settingTitle: element.replaceAll("provider_", ""),
              settingsValue: 0,
              toolTipText:
                  element.contains("provider_serviceman_can_cancel_booking")
                  ? "serviceman_booking_cancel_hint"
                  : "serviceman_can_edit_booking_hint",
              toolTipController: JustTheController(),
              keyValue: element,
            ),
          );
        }
      }

      initServiceLocationValue();
    } else {}
    // update();
  }

  Future<void> getServiceAvailabilitySettingsFromServer() async {
    Response response = await businessSettingRepo
        .getServiceAvailabilitySettingsFromServer();

    if (response.statusCode == 200 &&
        response.body["response_code"] == "default_200") {
      _serviceAvailabilitySettingResponseModel =
          ServiceAvailabilityModel.fromJson(response.body);
      _serviceAvailabilitySettings =
          _serviceAvailabilitySettingResponseModel
                  ?.content
                  ?.serviceAvailability ==
              1
          ? true
          : false;
      _serviceStartTime = DateConverter.dateTimeStringToDateOnly(
        _serviceAvailabilitySettingResponseModel
                ?.content
                ?.timeSchedule
                ?.startTime ??
            '00:00',
      );
      _serviceEndTime = DateConverter.dateTimeStringToDateOnly(
        _serviceAvailabilitySettingResponseModel
                ?.content
                ?.timeSchedule
                ?.endTime ??
            '00:00',
      );

      daysCheckList = List<bool>.filled(daysList.length, false);
      for (int i = 0; i < 7; i++) {
        _serviceAvailabilitySettingResponseModel?.content?.weekends?.forEach((
          element,
        ) {
          if (daysList[i] == element) {
            daysCheckList[i] = true;
          }
        });
      }
    } else {}
    update();
  }

  Future<void> updateBookingSettingsIntoServer() async {
    List<Map<String, String>> settingsData = [];

    for (int i = 0; i < _settingItem.length; i++) {
      settingsData.add({
        "key": _settingItem[i].keyValue!,
        "value": _settingItem[i].settingsValue.toString(),
      });
    }
    settingsData.addAll([
      {
        "key": "customer_location",
        "value": "${_isActiveServiceInCustomerLocation ? 1 : 0}",
      },
      {
        "key": "provider_location",
        "value": "${_isActiveServiceInProviderLocation ? 1 : 0}",
      },
    ]);
    _isLoading = true;
    update();
    Response response = await businessSettingRepo
        .updateBookingSettingIntoServer(jsonEncode(settingsData));
    if (response.statusCode == 200 &&
        response.body['response_code'] == "default_update_200") {
      showCustomSnackBar(
        "successfully_updated".tr,
        type: ToasterMessageType.success,
      );
    } else {
      showCustomSnackBar(response.body["message"] ?? "");
    }

    await getBookingSettingsDataFromServer();
    _isLoading = false;
    update();
  }

  Future<void> updateServiceAvailabilitySettingsIntoServer() async {
    await _ensureServiceAvailabilitySettingsLoaded();

    Map<String, dynamic> settingsData =
        _getServiceAvailabilitySettingsPayload();

    _isLoading = true;
    update();
    Response response = await businessSettingRepo
        .updateServiceAvailabilitySettingIntoServer(settingsData);
    if (response.statusCode == 200 &&
        response.body['response_code'] == "default_update_200") {
      showCustomSnackBar(
        "successfully_updated".tr,
        type: ToasterMessageType.success,
      );
      Get.find<UserProfileController>().getProviderInfo(reload: true);
    } else if (response.statusCode == 400 &&
        response.body['response_code'] == "default_400") {
      if (response.body['errors'] != null) {
        showCustomSnackBar(response.body["errors"][0]['message'] ?? "");
      }
    } else {
      showCustomSnackBar(response.body["message"] ?? "");
    }
    _isLoading = false;
    update();
  }

  void toggleSettingsValue(int index, int value) {
    _settingItem[index].settingsValue = value;
    update();
  }

  void toggleDaysCheckedValue(int index) {
    daysCheckList[index] = !daysCheckList[index];
    update();
  }

  Future<void> toggleServiceAvailabilitySettings({
    bool syncServer = true,
  }) async {
    if (_isLoading) {
      return;
    }

    if (syncServer) {
      _isLoading = true;
      update();
      await _ensureServiceAvailabilitySettingsLoaded();
      _isLoading = false;
    }

    // 1. Instant Optimistic Local Update — UI updates immediately (<16ms)
    _serviceAvailabilitySettings = !_serviceAvailabilitySettings;
    update();

    if (syncServer) {
      // 2. Background Server Sync
      _isLoading = true;
      update();

      Map<String, dynamic> settingsData =
          _getServiceAvailabilitySettingsPayload();

      Response response = await businessSettingRepo
          .updateServiceAvailabilitySettingIntoServer(settingsData);
      if (response.statusCode == 200 &&
          response.body['response_code'] == "default_update_200") {
        showCustomSnackBar(
          "successfully_updated".tr,
          type: ToasterMessageType.success,
        );
        Get.find<UserProfileController>().getProviderInfo(reload: false);
      } else {
        // Rollback state gracefully if API fails
        _serviceAvailabilitySettings = !_serviceAvailabilitySettings;
        update();
        showCustomSnackBar(
          response.body != null
              ? (response.body["message"] ?? "failed_to_update_availability".tr)
              : "network_connection_error".tr,
          type: ToasterMessageType.error,
        );
      }
      _isLoading = false;
      update();
    }
  }

  Future<void> _ensureServiceAvailabilitySettingsLoaded() async {
    if (_serviceStartTime == null ||
        _serviceEndTime == null ||
        _serviceAvailabilitySettingResponseModel == null) {
      await getServiceAvailabilitySettingsFromServer();
    }
  }

  Map<String, dynamic> _getServiceAvailabilitySettingsPayload() {
    List<String> weekends = [];

    for (int i = 0; i < daysCheckList.length; i++) {
      if (daysCheckList[i] == true) {
        weekends.add(daysList[i]);
      }
    }

    return {
      "_method": "put",
      "service_availability": _serviceAvailabilitySettings ? "1" : "0",
      "start_time": DateConverter.convertStringDateTo24HourFormat(
        _serviceStartTime ?? "12:00 AM",
      ),
      "end_time": DateConverter.convertStringDateTo24HourFormat(
        _serviceEndTime ?? "11:59 PM",
      ),
      "weekends": weekends,
    };
  }

  void initServiceLocationValue({bool shouldUpdate = false}) {
    final config = Get.find<SplashController>().configModel.content;
    final serviceLocations =
        _bookingSettingResponseModel?.content?.serviceLocation ?? [];

    if (config?.serviceAtProviderPlace == 1) {
      _isActiveServiceInProviderLocation = serviceLocations.contains("provider")
          ? true
          : false;
      _isActiveServiceInCustomerLocation = serviceLocations.contains("customer")
          ? true
          : false;
    } else {
      _isActiveServiceInProviderLocation = false;
      _isActiveServiceInCustomerLocation = true;
    }
    if (shouldUpdate) {
      update();
    }
  }

  void updateServiceLocationValue({
    required bool value,
    bool isCustomerLocation = true,
  }) {
    if (isCustomerLocation) {
      _isActiveServiceInCustomerLocation = value;
    } else {
      _isActiveServiceInProviderLocation = value;
    }
    update();
  }
}
