import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:d360captain/utils/core_export.dart';

class SignUpController extends GetxController {
  final AuthRepo authRepo;

  SignUpController({required this.authRepo});

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  final double _identityImageSize = 0;

  double get identityImageSize => _identityImageSize;

  bool _isLogoValid = true;

  bool get isLogoValid => _isLogoValid;

  bool _isCoverImageValidity = true;

  bool get isCoverImageValidity => _isCoverImageValidity;

  bool _isZoneValid = true;

  bool get isZoneValid => _isZoneValid;

  bool _isIdentityTypeValid = true;

  bool get isIdentityTypeValid => _isIdentityTypeValid;

  bool _isIdentityImageValid = true;

  bool get isIdentityImageValid => _isIdentityImageValid;

  int _selectedDigitalPaymentMethodIndex = -1;

  int get selectedDigitalPaymentMethodIndex =>
      _selectedDigitalPaymentMethodIndex;

  SignUpPageStep currentStep = SignUpPageStep.step1;

  BusinessPlanType? selectedBusinessPlan;

  SubscriptionPaymentType? selectedSubscriptionPaymentType;

  SubscriptionPackage? selectedSubscriptionPackage;

  List<XFile?>? _pickedIdentityImageList = [];

  List<XFile?> get pickedIdentityImage =>
      _pickedIdentityImageList ?? [];

  final List<MultipartBody> _selectedIdentityImageList = [];

  List<MultipartBody> get selectedIdentityImageList =>
      _selectedIdentityImageList;

  bool _keepPersonalInfoAsCompanyInfo = true;

  bool get keepPersonalInfoAsCompanyInfo =>
      _keepPersonalInfoAsCompanyInfo;

  // ---------------------------------------------------------------------------
  // TEXT CONTROLLERS
  // ---------------------------------------------------------------------------

  final TextEditingController companyNameController =
      TextEditingController();

  final TextEditingController companyPhoneController =
      TextEditingController();

  final TextEditingController companyAddressController =
      TextEditingController();

  final TextEditingController companyEmailController =
      TextEditingController();

  final TextEditingController contactPersonNameController =
      TextEditingController();

  final TextEditingController contactPersonPhoneController =
      TextEditingController();

  final TextEditingController contactPersonEmailController =
      TextEditingController();

  final TextEditingController identityTypeController =
      TextEditingController();
final TextEditingController identityNumberController =
    TextEditingController(text: 'N/A');

  final TextEditingController accountFirstNameController =
      TextEditingController();

  final TextEditingController accountLastNameController =
      TextEditingController();

  final TextEditingController accountEmailController =
      TextEditingController();

  final TextEditingController accountPhoneController =
      TextEditingController();

  final TextEditingController accountPasswordController =
      TextEditingController();

  final TextEditingController accountConfirmPasswordController =
      TextEditingController();

  // ---------------------------------------------------------------------------
  // OTHER DATA
  // ---------------------------------------------------------------------------

  String selectedIdentityType = "";
  String selectedGender = "";
  String selectedZoneId = "";

  String selectedZoneName = "";

  List<ZoneData> zoneList = [];

  String countryDialCode = "+880";

  XFile? _coverImageFile;

  XFile? get coverImageFile => _coverImageFile;

  XFile? _profileImageFile;

  XFile? get profileImageFile => _profileImageFile;

  XFile? pickedFile;

  // ---------------------------------------------------------------------------
  // INIT
  // ---------------------------------------------------------------------------

  @override
  void onInit() {
    super.onInit();

    _clearTextControllers();

    try {
      final splashController = Get.find<SplashController>();

      final countryCode =
          splashController.configModel.content?.countryCode;

      if (countryCode != null && countryCode.isNotEmpty) {
        countryDialCode =
            CountryCode.fromCountryCode(countryCode).dialCode ?? "+880";
      }
    } catch (e) {
      debugPrint(
        'SIGN UP: Could not read country code from config: $e',
      );
    }

    getZoneList();
  }

  void _clearTextControllers() {
    companyNameController.clear();
    companyPhoneController.clear();
    companyEmailController.clear();
    companyAddressController.clear();

    contactPersonNameController.clear();
    contactPersonPhoneController.clear();
    contactPersonEmailController.clear();

    identityTypeController.clear();
    identityNumberController.clear();

    accountFirstNameController.clear();
    accountLastNameController.clear();
    accountPhoneController.clear();
    accountEmailController.clear();

    accountPasswordController.clear();
    accountConfirmPasswordController.clear();
  }

  // ---------------------------------------------------------------------------
  // REGISTRATION
  // ---------------------------------------------------------------------------

  Future<void> registration(SignUpBody signUpBody) async {
    if (_profileImageFile == null) {
  showCustomSnackBar("Please upload your company logo");
  return;
}
  if (selectedGender.isEmpty) {
    showCustomSnackBar(
      "Please select your gender",
      type: ToasterMessageType.error,
    );
    return;
  }

  signUpBody.gender = selectedGender;


    if (_isLoading == true) {
      debugPrint(
        'SIGN UP: Registration already in progress. '
        'Ignoring duplicate tap.',
      );
      return;
    }

    _isLoading = true;
    update();

    debugPrint('');
    debugPrint('==========================================');
    debugPrint('       SIGN UP: REGISTRATION START');
    debugPrint('==========================================');

    try {
      debugPrint('Request body:');
      debugPrint('${signUpBody.toJson()}');

      debugPrint('');
      debugPrint('Profile image:');
      debugPrint('${_profileImageFile?.path}');

      debugPrint('');
      debugPrint('Cover image:');
      debugPrint('${_coverImageFile?.path}');

      debugPrint('');
      debugPrint(
        'Identity images count: '
        '${_selectedIdentityImageList.length}',
      );

      debugPrint('==========================================');

      final Response? response = await authRepo.registration(
        signUpBody: signUpBody,
        identityImage: _selectedIdentityImageList,
        profileImage: _profileImageFile,
        coverImage: _coverImageFile,
      );

      debugPrint('');
      debugPrint('==========================================');
      debugPrint('       SIGN UP: API RESPONSE');
      debugPrint('==========================================');
      debugPrint('Status code: ${response?.statusCode}');
      debugPrint('Status text: ${response?.statusText}');
      debugPrint('Response body: ${response?.body}');
      debugPrint(
        'Response body type: ${response?.body.runtimeType}',
      );
      debugPrint('==========================================');

      // -----------------------------------------------------------------------
      // NO RESPONSE
      // -----------------------------------------------------------------------

      if (response == null) {
        _stopLoading();

        showCustomSnackBar(
          'Registration request returned no response.',
          type: ToasterMessageType.error,
        );

        return;
      }

      final dynamic body = response.body;

      // -----------------------------------------------------------------------
      // SUCCESS
      // -----------------------------------------------------------------------

      if (response.statusCode == 200 &&
          body is Map &&
          body['response_code'] == 'provider_store_200') {
        await _handleSuccessfulRegistration(
          signUpBody,
          body,
        );

        return;
      }

      // -----------------------------------------------------------------------
      // VALIDATION ERROR
      // -----------------------------------------------------------------------

      if (response.statusCode == 400) {
        _stopLoading();

        _showRegistrationError(response);

        return;
      }

      // -----------------------------------------------------------------------
      // FORBIDDEN
      // -----------------------------------------------------------------------

      if (response.statusCode == 403) {
        _stopLoading();

        debugPrint('');
        debugPrint('==========================================');
        debugPrint('       SIGN UP: 403 FORBIDDEN');
        debugPrint('==========================================');
        debugPrint('Body: $body');
        debugPrint('Status text: ${response.statusText}');
        debugPrint('==========================================');

        String message =
            'Registration was rejected by the server.';

        if (body is Map) {
          if (body['message'] != null) {
            message = body['message'].toString();
          } else if (body['error'] != null) {
            message = body['error'].toString();
          } else if (body['errors'] is List &&
              (body['errors'] as List).isNotEmpty) {
            final firstError =
                (body['errors'] as List).first;

            if (firstError is Map &&
                firstError['message'] != null) {
              message =
                  firstError['message'].toString();
            }
          }
        }

        showCustomSnackBar(
          message,
          type: ToasterMessageType.error,
        );

        return;
      }

      // -----------------------------------------------------------------------
      // OTHER SERVER ERRORS
      // -----------------------------------------------------------------------

      _stopLoading();

      debugPrint('');
      debugPrint('SIGN UP: UNEXPECTED RESPONSE');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: $body');

      if (body is Map) {
        ApiChecker.checkApi(response);
      } else {
        showCustomSnackBar(
          body?.toString() ?? 'Registration failed.',
          type: ToasterMessageType.error,
        );
      }
    } catch (e, stackTrace) {
      _stopLoading();

      debugPrint('');
      debugPrint('==========================================');
      debugPrint('       SIGN UP: EXCEPTION');
      debugPrint('==========================================');
      debugPrint('ERROR: $e');
      debugPrint('');
      debugPrint('STACK TRACE:');
      debugPrint('$stackTrace');
      debugPrint('==========================================');

      showCustomSnackBar(
        e.toString(),
        type: ToasterMessageType.error,
      );
    }
  }

  // ---------------------------------------------------------------------------
  // SUCCESS HANDLER
  // ---------------------------------------------------------------------------

  Future<void> _handleSuccessfulRegistration(
    SignUpBody signUpBody,
    dynamic body,
  ) async {
    final config =
        Get.find<SplashController>().configModel.content;

    debugPrint('');
    debugPrint('==========================================');
    debugPrint('       SIGN UP: SUCCESS');
    debugPrint('==========================================');
    debugPrint(
      'Response code: ${body['response_code']}',
    );
    debugPrint(
      'Content: ${body['content']}',
    );
    debugPrint(
      'Email verification: ${config?.emailVerification}',
    );
    debugPrint(
      'Phone verification: ${config?.phoneVerification}',
    );
    debugPrint(
      'Firebase OTP: ${config?.firebaseOtpVerification}',
    );
    debugPrint('==========================================');

    // -------------------------------------------------------------------------
    // PAYMENT URL
    // -------------------------------------------------------------------------

    if (body['content'] != null &&
        body['content'].toString().trim().isNotEmpty) {
      final paymentUrl =
          body['content'].toString().trim();

      debugPrint(
        'SIGN UP: Payment URL received: $paymentUrl',
      );

      _stopLoading();

      resetAllValue();

      Get.to(
        PaymentScreen(
          url: paymentUrl,
          fromPage: "signUp",
        ),
      );

      return;
    }

    // -------------------------------------------------------------------------
    // PROVIDER REGISTRATION SUCCESS
    //
    // IMPORTANT:
    //
    // Do NOT send Firebase OTP here.
    //
    // The provider has been created successfully and is now
    // waiting for admin approval from the backend.
    //
    // Admin flow:
    //
    // Registration
    //      ↓
    // Onboarding Request
    //      ↓
    // Admin Accept
    //      ↓
    // Provider becomes approved/active
    //      ↓
    // Provider can login
    //
    // -------------------------------------------------------------------------

    debugPrint('');
    debugPrint('==========================================');
    debugPrint('       SIGN UP: PENDING ADMIN APPROVAL');
    debugPrint('==========================================');
    debugPrint(
      'Provider registration completed successfully.',
    );
    debugPrint(
      'No OTP will be requested at this stage.',
    );
    debugPrint(
      'Provider is waiting for admin approval.',
    );
    debugPrint('==========================================');

    _stopLoading();

    // Clear the signup form.
    resetAllValue();

    // Go back to login.
    Get.offNamed(RouteHelper.signIn);

    // Tell the provider what happened.
// Show a positive registration-success popup.
Get.dialog(
  Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 76,
            width: 76,
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: Colors.green,
              size: 52,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Registration Successful!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
  'Your registration has been completed successfully. '
  'Your account is ready to use. You can now log in '
  'and start using D360 Manpower.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Got it',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
  barrierDismissible: false,
);

    return;
  }

  // ---------------------------------------------------------------------------
  // REGISTRATION ERROR
  // ---------------------------------------------------------------------------

  void _showRegistrationError(Response response) {
    final dynamic body = response.body;

    String message = 'Registration failed.';

    if (body is Map) {
      final dynamic errors = body['errors'];

      if (errors is List && errors.isNotEmpty) {
        final dynamic firstError = errors.first;

        if (firstError is Map &&
            firstError['message'] != null) {
          message =
              firstError['message'].toString();
        } else if (firstError != null) {
          message = firstError.toString();
        }
      } else if (body['message'] != null) {
        message = body['message'].toString();
      }
    }

    debugPrint('');
    debugPrint('SIGN UP: VALIDATION ERROR');
    debugPrint('Message: $message');

    showCustomSnackBar(
      message,
      type: ToasterMessageType.error,
    );
  }

  // ---------------------------------------------------------------------------
  // LOADING
  // ---------------------------------------------------------------------------

  void _stopLoading() {
    _isLoading = false;
    update();
  }

  // ---------------------------------------------------------------------------
  // ZONES
  // ---------------------------------------------------------------------------

  Future<void> getZoneList() async {
    try {
      final Response? response =
          await authRepo.getZonesDataList();

      debugPrint('');
      debugPrint('SIGN UP: ZONE API');
      debugPrint(
        'Status: ${response?.statusCode}',
      );

      if (response == null) {
        return;
      }

      if (response.statusCode == 200 &&
          response.body is Map) {
        final dynamic data =
            response.body['content']?['data'];

        if (data is List) {
          zoneList = data
              .map(
                (element) =>
                    ZoneData.fromJson(element),
              )
              .toList();
        }
      } else {
        debugPrint(
          'SIGN UP: Failed to load zones: '
          '${response.body}',
        );
      }
    } catch (e, stackTrace) {
      debugPrint(
        'SIGN UP: getZoneList exception: $e',
      );

      debugPrint('$stackTrace');
    }

    update();
  }

  // ---------------------------------------------------------------------------
  // COMPANY LOGO
  // ---------------------------------------------------------------------------

Future<ImageSource?> _chooseImageSource() async {
  return await Get.bottomSheet<ImageSource>(
    SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Choose Image Source',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Take Photo'),
              onTap: () => Get.back(
                result: ImageSource.camera,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from Gallery'),
              onTap: () => Get.back(
                result: ImageSource.gallery,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

  // Future<void> pickCompanyLogo() async {
  //   final ImagePicker picker = ImagePicker();

  //   final XFile? image =
  //       await picker.pickImage(
  //     source: ImageSource.gallery,
  //     imageQuality: 80,
  //   );

  //   if (image != null) {
  //     _profileImageFile = image;

  //     update();
  //   }
  // }


Future<void> pickCompanyLogo() async {
  final ImageSource? source = await _chooseImageSource();

  if (source == null) return;

  final ImagePicker picker = ImagePicker();

  final XFile? image = await picker.pickImage(
    source: source,
    imageQuality: 80,
  );

  if (image != null) {
    _profileImageFile = image;
    update();
  }
}

  void removeCompanyLogo() {
    _profileImageFile = null;

    update();
  }

  // ---------------------------------------------------------------------------
  // PROFILE IMAGE
  // ---------------------------------------------------------------------------

  Future<void> pickProfileImage(
    bool isRemove,
  ) async {
    if (isRemove) {
      _profileImageFile = null;

      checkOthersFieldValidity(
        shouldUpdate: false,
      );

      update();

      return;
    }

    final XFile? image =
        await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) {
      return;
    }

    try {
      final double imageSize =
          await ImageSize.getImageSizeFromXFile(
        image,
      );

      if (imageSize >
          AppConstants.limitOfPickedImageSizeInMB) {
        _profileImageFile = null;

        showCustomSnackBar(
          "image_size_greater_than".tr,
          type: ToasterMessageType.info,
        );
      } else {
        _profileImageFile = image;
      }
    } catch (e) {
      debugPrint(
        'SIGN UP: Profile image size check failed: $e',
      );

      _profileImageFile = image;
    }

    checkOthersFieldValidity(
      shouldUpdate: false,
    );

    update();
  }

  // ---------------------------------------------------------------------------
  // GENERIC IMAGE
  // ---------------------------------------------------------------------------

  Future<void> pickImage() async {
    final XFile? image =
        await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) {
      return;
    }

    pickedFile = image;

    update();
  }

  // ---------------------------------------------------------------------------
  // IDENTITY IMAGE
  // ---------------------------------------------------------------------------

  Future<void> pickIdentityImage(
    bool isRemove, {
    int? index,
  }) async {
    if (isRemove) {
      if (index != null &&
          index >= 0 &&
          index <
              _selectedIdentityImageList.length) {
        _selectedIdentityImageList.removeAt(index);

        checkOthersFieldValidity(
          step2: true,
          shouldUpdate: false,
        );
      }

      update();

      return;
    }

    // final XFile? pickedImage =
    //     await ImagePicker().pickImage(
    //   source: ImageSource.gallery,
    //   imageQuality: 50,
    // );
    final ImageSource? source = await _chooseImageSource();

if (source == null) return;

final XFile? pickedImage =
    await ImagePicker().pickImage(
  source: source,
  imageQuality: 50,
);

    if (pickedImage == null) {
      checkOthersFieldValidity(
        step2: true,
        shouldUpdate: false,
      );

      update();

      return;
    }

    try {
      final double imageSize =
          await ImageSize.getImageSizeFromXFile(
        pickedImage,
      );

      if (imageSize >
          AppConstants.limitOfPickedImageSizeInMB) {
        showCustomSnackBar(
          "image_size_greater_than".tr,
          type: ToasterMessageType.info,
        );

        return;
      }

      if (pickedImage.path
          .toLowerCase()
          .endsWith('.gif')) {
        showCustomSnackBar(
          'can_not_upload_gif_file'.tr,
          type: ToasterMessageType.info,
        );

        return;
      }

      _selectedIdentityImageList.add(
        MultipartBody(
          'identity_images[]',
          pickedImage,
        ),
      );

      checkOthersFieldValidity(
        step2: true,
        shouldUpdate: false,
      );
    } catch (e) {
      debugPrint(
        'SIGN UP: Identity image error: $e',
      );
    }

    update();
  }

  // ---------------------------------------------------------------------------
  // RESET
  // ---------------------------------------------------------------------------

  void resetAllValue() {
    debugPrint(
      'SIGN UP: Resetting signup controller',
    );

    _clearTextControllers();

    currentStep = SignUpPageStep.step1;

    // Images
    _profileImageFile = null;
    _coverImageFile = null;
    pickedFile = null;
    _pickedIdentityImageList = [];

    // Clear multipart identity images too.
    _selectedIdentityImageList.clear();

    // Signup selections
    selectedBusinessPlan = null;
    selectedSubscriptionPackage = null;
    selectedSubscriptionPaymentType = null;
    _selectedDigitalPaymentMethodIndex = -1;

    // Location / identity
    selectedZoneId = '';
    selectedZoneName = '';
    selectedGender = '';
    selectedIdentityType = '';

    // Validation
    _isLogoValid = true;
    _isCoverImageValidity = true;
    _isZoneValid = true;
    _isIdentityTypeValid = true;
    _isIdentityImageValid = true;
    _keepPersonalInfoAsCompanyInfo = true;

    update();
  }

  // ---------------------------------------------------------------------------
  // CONTACT PERSON
  // ---------------------------------------------------------------------------

  void togglePersonalInfoAsCompanyInfo() {
    _keepPersonalInfoAsCompanyInfo =
        !_keepPersonalInfoAsCompanyInfo;

    if (keepPersonalInfoAsCompanyInfo) {
      contactPersonNameController.text =
          companyNameController.text;

      contactPersonPhoneController.text =
          companyPhoneController.text;

      contactPersonEmailController.text =
          companyEmailController.text;
    } else {
      contactPersonNameController.clear();
      contactPersonPhoneController.clear();
      contactPersonEmailController.clear();
    }

    update();
  }

  void autoSaveContactPersonInfoAsGeneralInfo() {
    if (keepPersonalInfoAsCompanyInfo) {
      contactPersonNameController.text =
          companyNameController.text;

      contactPersonPhoneController.text =
          companyPhoneController.text;

      contactPersonEmailController.text =
          companyEmailController.text;
    }

    Future.delayed(
      const Duration(milliseconds: 50),
      () {
        update();
      },
    );
  }

  // ---------------------------------------------------------------------------
  // PAYMENT
  // ---------------------------------------------------------------------------

  void updateDigitalPaymentMethodIndex(
    int index, {
    bool isUpdate = true,
  }) {
    _selectedDigitalPaymentMethodIndex = index;

    if (isUpdate) {
      update();
    }
  }

  // ---------------------------------------------------------------------------
  // BUSINESS PLAN
  // ---------------------------------------------------------------------------

  void updateBusinessPlanType(
    BusinessPlanType type, {
    bool shouldUpdate = true,
  }) {
    selectedBusinessPlan = type;

    if (shouldUpdate) {
      update();
    }
  }

  // ---------------------------------------------------------------------------
  // SUBSCRIPTION PAYMENT
  // ---------------------------------------------------------------------------

  void updateSubscriptionPaymentType(
    SubscriptionPaymentType type, {
    bool shouldUpdate = true,
  }) {
    selectedSubscriptionPaymentType = type;

    if (shouldUpdate) {
      update();
    }
  }

  // ---------------------------------------------------------------------------
  // SUBSCRIPTION
  // ---------------------------------------------------------------------------

  void updateSelectedSubscription(
    SubscriptionPackage? sub, {
    bool shouldUpdate = true,
  }) {
    selectedSubscriptionPackage = sub;

    if (shouldUpdate) {
      update();
    }
  }

  // ---------------------------------------------------------------------------
  // ZONE
  // ---------------------------------------------------------------------------

  void setZoneData(
    String newZoneName,
    String newZoneId,
  ) {
    selectedZoneName = newZoneName;
    selectedZoneId = newZoneId;

    update();
  }

  // ---------------------------------------------------------------------------
  // IDENTITY TYPE
  // ---------------------------------------------------------------------------
  void setGender(String gender) {
  selectedGender = gender;
  update();
}
  void setIdentityType(
    String newIdentityType,
  ) {
    selectedIdentityType = newIdentityType;

    identityTypeController.text =
        newIdentityType;

    update();
  }

  // ---------------------------------------------------------------------------
  // STEP
  // ---------------------------------------------------------------------------

  void updateRegistrationStep(
    SignUpPageStep currentPage,
  ) {
    currentStep = currentPage;

    update();
  }

  // ---------------------------------------------------------------------------
  // ADDRESS
  // ---------------------------------------------------------------------------

  void setAddressControllerText(
    String addressText,
  ) {
    if (kDebugMode) {
      debugPrint(
        'setAddressControllerText called with: '
        '$addressText',
      );

      debugPrint(
        'Old text: '
        '${companyAddressController.text}',
      );
    }

    companyAddressController.text =
        addressText;

    update();

    if (kDebugMode) {
      debugPrint(
        'New text: '
        '${companyAddressController.text}',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // VALIDATION
  // ---------------------------------------------------------------------------

  void checkOthersFieldValidity({
    bool shouldUpdate = true,
    bool isInitial = false,
    bool step1 = false,
    bool step2 = false,
  }) {
if (step1) {
  _isLogoValid =
      profileImageFile != null || isInitial;

  _isCoverImageValidity =
      coverImageFile != null || isInitial;
}
else if (step2) {
      _isZoneValid =
          selectedZoneName.isNotEmpty ||
              isInitial;

      _isIdentityTypeValid =
          selectedIdentityType.isNotEmpty ||
              isInitial;

      _isIdentityImageValid =
          _selectedIdentityImageList.isNotEmpty ||
              isInitial;
    } else {
      _isLogoValid = true;
      _isCoverImageValidity = true;
      _isZoneValid = true;
      _isIdentityTypeValid = true;
      _isIdentityImageValid = true;
    }

    if (shouldUpdate) {
      update();
    }
  }

  // ---------------------------------------------------------------------------
  // COVER IMAGE
  // ---------------------------------------------------------------------------

  Future<void> pickCoverImage() async {
    final XFile? image =
        await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );

    if (image == null) {
      return;
    }

    _coverImageFile = image;

    checkOthersFieldValidity(
      shouldUpdate: false,
    );

    update();
  }

  // ---------------------------------------------------------------------------
  // DISPOSE
  // ---------------------------------------------------------------------------

  @override
  void onClose() {
    companyNameController.dispose();
    companyPhoneController.dispose();
    companyAddressController.dispose();
    companyEmailController.dispose();

    contactPersonNameController.dispose();
    contactPersonPhoneController.dispose();
    contactPersonEmailController.dispose();

    identityTypeController.dispose();
    identityNumberController.dispose();

    accountFirstNameController.dispose();
    accountLastNameController.dispose();
    accountEmailController.dispose();
    accountPhoneController.dispose();

    accountPasswordController.dispose();
    accountConfirmPasswordController.dispose();

    super.onClose();
  }
}