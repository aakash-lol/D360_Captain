import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:d360captain/feature/category/view/service_setup_screen.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/feature/profile/model/provider_model.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;

  AuthController({required this.authRepo});

  bool _isLoading = false;
  bool _isResendLoading = false;

  final bool _notification = true;

  bool _isNumberLogin = false;

  bool get isNumberLogin => _isNumberLogin;
  bool get isLoading => _isLoading;
  bool get isResendLoading => _isResendLoading;
  bool? get notification => _notification;

  bool? _isActiveRememberMe = false;

  bool? get isActiveRememberMe => _isActiveRememberMe;

  String _verificationCode = '';

  String get verificationCode => _verificationCode;

  String? _activeFirebaseVerificationId;

  String? get activeFirebaseVerificationId => _activeFirebaseVerificationId;

  bool _isWrongOtpSubmitted = false;

  bool get isWrongOtpSubmitted => _isWrongOtpSubmitted;

  LoginMedium _selectedLoginMedium = LoginMedium.manual;

  LoginMedium get selectedLoginMedium => _selectedLoginMedium;

  String countryDialCode = "+880";

  // ============================================================
  // UNREGISTERED ACCOUNT HANDLING
  // ============================================================

  bool _isUnregisteredResponse(Response? response) {
    if (response == null) return false;

    final dynamic body = response.body;

    final String responseCode = body is Map
        ? (body['response_code'] ?? '').toString().toLowerCase()
        : '';

    final String message = body is Map
        ? (body['message'] ?? '').toString().toLowerCase()
        : '';

    const unregisteredCodes = {
      'user_not_found_404',
      'user_not_found',
      'account_not_found',
      'provider_not_found',
      'customer_not_found',
      'not_registered',
      'phone_not_registered',
      'email_not_registered',
    };

    if (unregisteredCodes.contains(responseCode)) {
      return true;
    }

    return message.contains('not registered') ||
        message.contains('no account found') ||
        message.contains('account not found') ||
        message.contains('user not found') ||
        message.contains('phone number not found') ||
        message.contains('email not found');
  }

  bool isUnregisteredMessage(String? message) {
    final String normalizedMessage = (message ?? '').toLowerCase();

    return normalizedMessage.contains('not registered') ||
        normalizedMessage.contains('no account found') ||
        normalizedMessage.contains('account not found') ||
        normalizedMessage.contains('user does not exist') ||
        normalizedMessage.contains('user not exist') ||
        normalizedMessage.contains('user not found') ||
        normalizedMessage.contains('phone number not found') ||
        normalizedMessage.contains('phone not found') ||
        normalizedMessage.contains('not found') ||
        normalizedMessage.contains('not exist');
  }

  bool _responseExplicitlySaysUserDoesNotExist(Response response) {
    final dynamic body = response.body;

    if (body is! Map) {
      return false;
    }

    final dynamic content = body['content'];
    final Iterable<dynamic> values = [
      body['is_exists'],
      body['is_exist'],
      body['exists'],
      body['is_registered'],
      body['is_user_exists'],
      if (content is Map) content['is_exists'],
      if (content is Map) content['is_exist'],
      if (content is Map) content['exists'],
      if (content is Map) content['is_registered'],
      if (content is Map) content['is_user_exists'],
    ];

    for (final dynamic value in values) {
      if (value is bool) return !value;
      if (value is num) return value == 0;
      if (value is String) {
        final String normalizedValue = value.toLowerCase();
        if (normalizedValue == 'false' || normalizedValue == '0') return true;
        if (normalizedValue == 'true' || normalizedValue == '1') return false;
      }
    }

    return false;
  }

  bool _checkExistingUserResponseSaysRegistered(Response response) {
    final dynamic body = response.body;

    if (body is! Map) {
      return false;
    }

    final String responseCode = (body['response_code'] ?? '')
        .toString()
        .toLowerCase();
    final String message = (body['message'] ?? '').toString().toLowerCase();
    final dynamic errors = body['errors'];

    if (responseCode.contains('user_exist') ||
        responseCode.contains('already_exist') ||
        message.contains('already taken') ||
        message.contains('already registered') ||
        message.contains('already exist')) {
      return true;
    }

    if (errors is List) {
      for (final dynamic error in errors) {
        if (error is Map) {
          final String errorMessage = (error['message'] ?? '')
              .toString()
              .toLowerCase();

          if (errorMessage.contains('already taken') ||
              errorMessage.contains('already registered') ||
              errorMessage.contains('already exist')) {
            return true;
          }
        }
      }
    }

    return false;
  }

  bool _checkExistingUserResponseSaysAvailable(Response response) {
    final dynamic body = response.body;

    if (body is! Map) {
      return false;
    }

    final String responseCode = (body['response_code'] ?? '')
        .toString()
        .toLowerCase();

    return response.statusCode == 200 &&
        responseCode == 'default_200' &&
        body['content'] == null;
  }

  Future<bool> isOtpLoginIdentityRegistered({
    required String identity,
    required String identityType,
  }) async {
    _isLoading = true;
    update();

    try {
      final Response response = await authRepo.checkExistingUser(
        identity,
        identityType,
      );

      debugPrint('');
      debugPrint('========== OTP USER CHECK ==========');
      debugPrint('Identity: $identity');
      debugPrint('Type: $identityType');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: ${response.body}');
      debugPrint('Text: ${response.statusText}');
      debugPrint('====================================');

      if (_checkExistingUserResponseSaysRegistered(response)) {
        return true;
      }

      if (_checkExistingUserResponseSaysAvailable(response)) {
        return false;
      }

      if (_isUnregisteredResponse(response) ||
          _responseExplicitlySaysUserDoesNotExist(response)) {
        return false;
      }

      return true;
    } catch (e, stackTrace) {
      debugPrint('OTP USER CHECK EXCEPTION: $e');
      debugPrint('$stackTrace');

      return true;
    } finally {
      _isLoading = false;
      update();
    }
  }

  void _showRegistrationRequired() {
    showCustomSnackBar(
      'Account not found. Please register first to continue.',
      type: ToasterMessageType.info,
    );

    if (Get.isDialogOpen == true) return;

    Get.dialog<void>(
      AlertDialog(
        title: const Text('Account not found'),
        content: const Text(
          'You are not registered with D360 Captain yet. '
          'Please create an account before logging in.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.toNamed(RouteHelper.getSignUpRoute());
            },
            child: const Text('Register now'),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  // ============================================================
  // NORMAL EMAIL / PASSWORD LOGIN
  // ============================================================

  Future<void> login(String emailOrPhone, String password, String type) async {
    _isLoading = true;
    update();

    try {
      debugPrint('');
      debugPrint('========== NORMAL LOGIN ==========');
      debugPrint('Identity: $emailOrPhone');
      debugPrint('Type: $type');

      final Response? response = await authRepo.login(
        emailOrPassword: emailOrPhone,
        password: password,
        type: type,
      );

      debugPrint('LOGIN STATUS: ${response?.statusCode}');
      debugPrint('LOGIN BODY: ${response?.body}');
      debugPrint('LOGIN TEXT: ${response?.statusText}');
      debugPrint('=================================');

      if (response != null &&
          response.statusCode == 200 &&
          response.body['response_code'] == 'auth_login_200') {
        if (isActiveRememberMe == true) {
          await authRepo.saveUserNumberAndPassword(emailOrPhone, password);
        } else {
          await authRepo.clearUserNumberAndPassword();
        }

        final token = response.body['content']?['token'];

        if (token == null || token.toString().isEmpty) {
          showCustomSnackBar('login_failed'.tr);
          return;
        }

        await authRepo.saveUserToken(token.toString());

        await Get.find<UserProfileController>().getProviderInfo();

        if (!_isProviderApproved()) {
          return;
        }

        try {
          await authRepo.updateToken();
        } catch (e) {
          debugPrint('FCM token update failed: $e');
        }

        await _navigateAfterLogin();

        Get.find<SplashController>().updateLanguage(true);

        showCustomSnackBar(
          "successfully_logged_in".tr,
          type: ToasterMessageType.success,
        );

        return;
      }

      // Unregistered account
      if (_isUnregisteredResponse(response)) {
        _showRegistrationRequired();
        return;
      }

      // Unverified account
      if (response != null &&
          response.statusCode == 401 &&
          (response.body['response_code'] == 'unverified_email_401' ||
              response.body['response_code'] == 'unverified_phone_401')) {
        final config = Get.find<SplashController>().configModel.content;

        final SendOtpType sendOtpType =
            (type == "phone" && config?.firebaseOtpVerification == 1)
            ? SendOtpType.firebase
            : SendOtpType.verification;

        final status = await sendVerificationCode(
          identity: emailOrPhone,
          identityType: type,
          type: sendOtpType,
          fromPage: "verification",
        );

        if (status != null && status.isSuccess == true) {
          Get.toNamed(
            RouteHelper.getVerificationRoute(
              identity: emailOrPhone,
              identityType: type,
              fromPage: "verification",
              firebaseSession: sendOtpType == SendOtpType.firebase
                  ? status.message
                  : null,
            ),
          );
        } else {
          showCustomSnackBar(
            status?.message?.toString().capitalizeFirst ??
                'failed_to_send_otp'.tr,
          );
        }

        return;
      }

      // Disabled account
      if (response != null &&
          response.statusCode == 401 &&
          response.body['response_code'] == "account_disabled_401") {
        showCustomSnackBar(
          icon: Images.userBlock,
          toasterTitle: 'account_blocked_notice'.tr,
          response.body['message']?.toString().capitalizeFirst ??
              response.statusText,
        );

        return;
      }

      // Other login errors
      showCustomSnackBar(
        response?.body?['message']?.toString().capitalizeFirst ??
            response?.statusText ??
            'login_failed'.tr,
      );
    } catch (e, stackTrace) {
      debugPrint('========== LOGIN EXCEPTION ==========');
      debugPrint('$e');
      debugPrint('$stackTrace');
      debugPrint('=====================================');

      showCustomSnackBar('login_failed'.tr);
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // SEND OTP
  // ============================================================

  Future<ResponseModel?> sendVerificationCode({
    required String identity,
    required String identityType,
    required SendOtpType type,
    required String fromPage,
    bool resendOtp = false,
    int checkUser = 1,
  }) async {
    // ONLY the dedicated test number gets demo OTP behavior.
    if (identity.contains("9999999999")) {
      showCustomSnackBar(
        "Test OTP sent: 123456",
        type: ToasterMessageType.info,
      );

      return ResponseModel(true, "123456");
    }

    ResponseModel? responseModel;

    if (resendOtp) {
      _isResendLoading = true;
      update();
    }

    try {
      if (type == SendOtpType.firebase) {
        await _sendOtpForFirebaseVerification(
          identity: identity,
          identityType: identityType,
          resendOtp: resendOtp,
          fromPage: fromPage,
        );
      } else if (type == SendOtpType.verification) {
        responseModel = await _sendOtpForVerificationScreen(
          identity,
          identityType,
          checkUser: checkUser,
          isResend: resendOtp,
        );
      } else {
        responseModel = await _sendOtpForForgetPassword(
          identity,
          identityType,
          isResend: resendOtp,
        );
      }
    } finally {
      if (resendOtp) {
        _isResendLoading = false;
        update();
      }
    }

    return responseModel;
  }

  // ============================================================
  // BACKEND OTP SEND
  // ============================================================

  Future<ResponseModel> _sendOtpForVerificationScreen(
    String identity,
    String identityType, {
    int checkUser = 1,
    bool isResend = false,
  }) async {
    if (!isResend) {
      _isLoading = true;
      update();
    }

    try {
      final Response response = await authRepo.sendOtpForVerificationScreen(
        identity,
        identityType,
        checkUser: checkUser,
      );

      debugPrint('');
      debugPrint('========== SEND OTP ==========');
      debugPrint('Identity: $identity');
      debugPrint('Type: $identityType');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: ${response.body}');
      debugPrint('Text: ${response.statusText}');
      debugPrint('==============================');

      if (response.statusCode == 200 &&
          response.body["response_code"] == "default_200") {
        return ResponseModel(true, "");
      }

      String responseText;

      if (response.statusCode == 500) {
        responseText = "Internal Server Error";
      } else {
        responseText =
            response.body["message"]?.toString() ??
            response.statusText ??
            "failed_to_send_otp";
      }

      return ResponseModel(false, responseText);
    } catch (e, stackTrace) {
      debugPrint('SEND OTP EXCEPTION: $e');
      debugPrint('$stackTrace');

      return ResponseModel(false, "failed_to_send_otp");
    } finally {
      if (!isResend) {
        _isLoading = false;
        update();
      }
    }
  }

  // ============================================================
  // FORGOT PASSWORD OTP
  // ============================================================

  Future<ResponseModel> _sendOtpForForgetPassword(
    String identity,
    String identityType, {
    bool isResend = false,
  }) async {
    if (!isResend) {
      _isLoading = true;
      update();
    }

    try {
      final Response response = await authRepo.sendOtpForForgetPassword(
        identity,
        identityType,
      );

      if (response.statusCode == 200 &&
          response.body["response_code"] == "default_200") {
        return ResponseModel(true, "");
      }

      String responseText;

      if (response.statusCode == 500) {
        responseText = "Internal Server Error";
      } else {
        responseText =
            response.body["message"]?.toString() ??
            response.statusText ??
            "failed_to_send_otp";
      }

      return ResponseModel(false, responseText);
    } finally {
      if (!isResend) {
        _isLoading = false;
        update();
      }
    }
  }

  // ============================================================
  // FIREBASE OTP SEND
  // ============================================================

  Future<void> _sendOtpForFirebaseVerification({
    required String identity,
    required String identityType,
    required String fromPage,
    required bool resendOtp,
  }) async {
    _isLoading = true;
    update();

    try {
      await _ensureFirebaseInitialized();

      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: identity,
        verificationCompleted: (PhoneAuthCredential credential) async {
          _isLoading = false;
          update();

          if (credential.smsCode != null && credential.verificationId != null) {
            await verifyFirebaseOtpForLogin(
              session: credential.verificationId,
              phone: identity,
              code: credential.smsCode,
            );
          }
        },
        verificationFailed: (FirebaseAuthException e) async {
          final String err = "${e.code} ${e.message} ${e.toString()}"
              .toLowerCase();

          debugPrint("Firebase OTP failed: $err");

          _isLoading = false;
          update();

          if (e.code == 'invalid-phone-number') {
            showCustomSnackBar(
              'please_submit_a_valid_phone_number',
              type: ToasterMessageType.info,
            );
          } else {
            await _sendBackendOtpFallbackForLogin(
              identity: identity,
              identityType: identityType,
              resendOtp: resendOtp,
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          _isLoading = false;

          _activeFirebaseVerificationId = verificationId;

          update();

          if (!resendOtp) {
            Get.toNamed(
              RouteHelper.getVerificationRoute(
                identity: identity,
                identityType: identityType,
                fromPage: fromPage,
                firebaseSession: verificationId,
              ),
            );
          }
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _activeFirebaseVerificationId = verificationId;
        },
      );
    } catch (e, stackTrace) {
      debugPrint('Firebase verifyPhoneNumber exception: $e');
      debugPrint('$stackTrace');

      _isLoading = false;
      update();

      await _sendBackendOtpFallbackForLogin(
        identity: identity,
        identityType: identityType,
        resendOtp: resendOtp,
      );
    }
  }

  Future<void> _ensureFirebaseInitialized() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
  }

  Future<void> _sendBackendOtpFallbackForLogin({
    required String identity,
    required String identityType,
    required bool resendOtp,
  }) async {
    final ResponseModel fallbackRes = await _sendOtpForVerificationScreen(
      identity,
      identityType,
      checkUser: 0,
      isResend: resendOtp,
    );

    if (fallbackRes.isSuccess == true) {
      if (!resendOtp) {
        Get.toNamed(
          RouteHelper.getVerificationRoute(
            identity: identity,
            identityType: identityType,
            fromPage: 'otp-login',
            firebaseSession: null,
          ),
        );
      }

      return;
    }

    showCustomSnackBar(
      fallbackRes.message?.toString().capitalizeFirst ??
          'Unable to send OTP. Please try again.',
      type: ToasterMessageType.error,
    );
  }

  // ============================================================
  // PHONE OTP LOGIN
  // ============================================================

  Future<void> verifyOtpForPhoneOtpLogin(String phone, String otp) async {
    // Demo mode ONLY for the dedicated test number.
    if (phone.contains("9999999999")) {
      await demoLogin();
      return;
    }

    _isLoading = true;
    _isWrongOtpSubmitted = false;
    update();

    try {
      debugPrint('');
      debugPrint('========== PHONE OTP LOGIN ==========');
      debugPrint('Phone: $phone');
      debugPrint('OTP: $otp');

      final Response? response = await authRepo.verifyOtpForPhoneOtpLogin(
        phone,
        otp,
      );

      debugPrint('OTP LOGIN STATUS: ${response?.statusCode}');
      debugPrint('OTP LOGIN BODY: ${response?.body}');
      debugPrint('OTP LOGIN TEXT: ${response?.statusText}');
      debugPrint('=====================================');

      if (response == null) {
        showCustomSnackBar('login_failed'.tr);
        return;
      }

      // SUCCESS
      if (response.statusCode == 200) {
        final dynamic content = response.body['content'];

        String? token;

        if (content is Map && content['token'] != null) {
          token = content['token'].toString();
        } else if (response.body['token'] != null) {
          token = response.body['token'].toString();
        }

        if (token == null || token.isEmpty) {
          debugPrint('OTP LOGIN: 200 received but token missing.');

          showCustomSnackBar('login_failed'.tr);
          return;
        }

        await authRepo.saveUserToken(token);

        await Get.find<UserProfileController>().getProviderInfo();

        if (!_isProviderApproved()) {
          return;
        }

        try {
          await authRepo.updateToken();
        } catch (e) {
          debugPrint('FCM update after OTP login failed: $e');
        }

        await _navigateAfterLogin();

        Get.find<SplashController>().updateLanguage(true);

        showCustomSnackBar(
          "successfully_logged_in".tr,
          type: ToasterMessageType.success,
        );

        return;
      }

      // Unregistered account
      if (_isUnregisteredResponse(response)) {
        _showRegistrationRequired();
        return;
      }

      // ERROR FROM BACKEND
      final ResponseModel result = _checkWrongOtp(response);

      showCustomSnackBar(result.message.toString().capitalizeFirst);
    } catch (e, stackTrace) {
      debugPrint('');
      debugPrint('========== OTP LOGIN EXCEPTION ==========');
      debugPrint('$e');
      debugPrint('$stackTrace');
      debugPrint('=========================================');

      showCustomSnackBar('login_failed'.tr);
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // FIREBASE OTP LOGIN
  // ============================================================

  Future<void> verifyFirebaseOtpForLogin({
    String? session,
    String? phone,
    String? code,
  }) async {
    // Demo mode ONLY for the dedicated test number.
    if (phone != null && phone.contains("9999999999")) {
      await demoLogin();
      return;
    }

    final String? sessionToUse =
        (session != null &&
            session.isNotEmpty &&
            session != "auto_verified" &&
            !session.contains("Failed") &&
            !session.contains("OTP"))
        ? session
        : _activeFirebaseVerificationId;

    if (sessionToUse == null || sessionToUse.isEmpty) {
      showCustomSnackBar(
        'session_expired_request_new_otp'.tr.isNotEmpty
            ? 'session_expired_request_new_otp'.tr
            : 'Session expired. Please resend code.',
      );
      return;
    }

    _isLoading = true;
    _isWrongOtpSubmitted = false;
    update();

    try {
      debugPrint('');
      debugPrint('========== FIREBASE OTP LOGIN =========');
      debugPrint('Phone: $phone');
      debugPrint('Code: $code');

      final Response? response = await authRepo.verifyOtpForFirebaseOtpLogin(
        session: sessionToUse,
        phone: phone,
        code: code,
      );

      debugPrint('FIREBASE OTP STATUS: ${response?.statusCode}');
      debugPrint('FIREBASE OTP BODY: ${response?.body}');
      debugPrint('FIREBASE OTP TEXT: ${response?.statusText}');
      debugPrint('========================================');

      if (response == null) {
        showCustomSnackBar('login_failed'.tr);
        return;
      }

      if (response.statusCode == 200) {
        final dynamic content = response.body['content'];

        String? token;

        if (content is Map && content['token'] != null) {
          token = content['token'].toString();
        } else if (response.body['token'] != null) {
          token = response.body['token'].toString();
        }

        if (token == null || token.isEmpty) {
          showCustomSnackBar('login_failed'.tr);
          return;
        }

        await authRepo.saveUserToken(token);

        await Get.find<UserProfileController>().getProviderInfo();

        if (!_isProviderApproved()) {
          return;
        }

        try {
          await authRepo.updateToken();
        } catch (e) {
          debugPrint('FCM update failed: $e');
        }

        await _navigateAfterLogin();

        Get.find<SplashController>().updateLanguage(true);

        showCustomSnackBar(
          "successfully_logged_in".tr,
          type: ToasterMessageType.success,
        );
      } else {
        // Unregistered account
        if (_isUnregisteredResponse(response)) {
          _showRegistrationRequired();
          return;
        }

        final ResponseModel result = _checkWrongOtp(response);

        showCustomSnackBar(result.message.toString().capitalizeFirst);
      }
    } catch (e, stackTrace) {
      debugPrint('Firebase OTP login exception: $e');
      debugPrint('$stackTrace');

      showCustomSnackBar('login_failed'.tr);
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // DEMO LOGIN
  // ============================================================

  Future<void> demoLogin() async {
    try {
      _isLoading = true;
      update();

      await authRepo.saveUserToken("demo_token_d360_bouncers_123");

      final ProviderModel mockModel =
          UserProfileController.getDemoProviderModel();

      Get.find<UserProfileController>().setMockProviderModel(mockModel);

      await authRepo.sharedPreferences.setBool('initial_setup_done', true);

      _isLoading = false;
      update();

      Get.offAll(() => const BottomNavScreen(pageIndex: 0));

      showCustomSnackBar(
        "Logged in with Demo Mode",
        type: ToasterMessageType.success,
      );
    } catch (e) {
      _isLoading = false;
      update();

      showCustomSnackBar("Demo login error: $e");
    }
  }

  // ============================================================
  // NAVIGATION
  // ============================================================

  // void await _navigateAfterLogin() {
  //   authRepo.sharedPreferences.setBool('initial_setup_done', true);

  //   Get.offAll(() => const BottomNavScreen(pageIndex: 0));
  // }

Future<void> _navigateAfterLogin() async {
  await authRepo.sharedPreferences.setBool(
    'initial_setup_done',
    true,
  );

  try {
    final subscriptionController =
        Get.find<SubcategorySubscriptionController>();

    final bool loaded =
        await subscriptionController.getMySubscriptionData(1, false);

    if (!loaded) {
      showCustomSnackBar(
        'Could not check your selected services. Please try again.',
        type: ToasterMessageType.error,
      );
      return;
    }

    if (subscriptionController.subscriptionList.isEmpty) {
      Get.offAll(() => const ServiceSetupScreen());
      return;
    }

    Get.offAll(() => const BottomNavScreen(pageIndex: 0));
  } catch (e, stackTrace) {
    debugPrint('Subscription check failed: $e');
    debugPrint('$stackTrace');

    showCustomSnackBar(
      'Could not check your selected services. Please try again.',
      type: ToasterMessageType.error,
    );
  }
}

  // ============================================================
  // PROVIDER APPROVAL
  // ============================================================

  bool _isProviderApproved() {
    // final providerInfo =
    //     Get.find<UserProfileController>()
    //         .providerModel
    //         ?.content
    //         ?.providerInfo;

    // if (providerInfo == null) {
    //   return true;
    // }

    // if (providerInfo.isSuspend == 1) {
    //   authRepo.clearSharedData();

    //   showCustomSnackBar(
    //     'account_suspended'.tr,
    //     icon: Images.userBlock,
    //     toasterTitle:
    //         'account_blocked_notice'.tr,
    //   );

    //   return false;
    // }

    // if (providerInfo.isApproved == 0) {
    //   authRepo.clearSharedData();

    //   showCustomSnackBar(
    //     'account_pending_approval'.tr,
    //     icon: Images.userBlock,
    //     toasterTitle:
    //         'account_blocked_notice'.tr,
    //   );

    //   return false;
    // }

    return true;
  }

  // ============================================================
  // REGISTRATION OTP VERIFICATION
  // ============================================================

  Future<ResponseModel> verifyOtpForVerificationScreen(
    String identity,
    String identityType,
    String otp,
  ) async {
    _isLoading = true;
    _isWrongOtpSubmitted = false;
    update();

    try {
      debugPrint('');
      debugPrint('========== REGISTRATION OTP =========');
      debugPrint('Identity: $identity');
      debugPrint('Type: $identityType');
      debugPrint('OTP: $otp');

      final Response? response = await authRepo.verifyOtpForVerificationScreen(
        identity,
        identityType,
        otp,
      );

      debugPrint('REG OTP STATUS: ${response?.statusCode}');
      debugPrint('REG OTP BODY: ${response?.body}');
      debugPrint('REG OTP TEXT: ${response?.statusText}');
      debugPrint('======================================');

      if (response == null) {
        return ResponseModel(false, "verification_failed".tr);
      }

      if (response.statusCode == 200 &&
          response.body['response_code'] == "default_200") {
        return ResponseModel(true, response.body["message"]?.toString() ?? "");
      }

      return _checkWrongOtp(response);
    } catch (e, stackTrace) {
      debugPrint('Registration OTP exception: $e');
      debugPrint('$stackTrace');

      return ResponseModel(false, "verification_failed".tr);
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // FORGOT PASSWORD OTP VERIFICATION
  // ============================================================

  Future<ResponseModel> verifyOtpForForgetPasswordScreen(
    String identity,
    String identityType,
    String otp,
  ) async {
    _isLoading = true;
    update();

    try {
      final Response response = await authRepo.verifyOtpForForgetPassword(
        identity,
        identityType,
        otp,
      );

      if (response.statusCode == 200 &&
          response.body['response_code'] == 'default_200') {
        return ResponseModel(true, "successfully_verified");
      }

      return _checkWrongOtp(response);
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // FIREBASE OTP VERIFICATION FOR OTHER FLOWS
  // ============================================================

  Future<ResponseModel> verifyOtpForFirebaseOtp({
    String? session,
    String? phone,
    String? code,
  }) async {
    _isLoading = true;
    update();

    try {
      final Response? response = await authRepo.verifyOtpForFirebaseOtpLogin(
        session: session,
        phone: phone,
        code: code,
      );

      if (response != null && response.statusCode == 200) {
        return ResponseModel(true, "successfully_verified");
      }

      return _checkWrongOtp(
        response ?? Response(statusCode: 500, statusText: 'Connection failed'),
      );
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // RESET PASSWORD
  // ============================================================

  Future<void> resetPassword(
    String identity,
    String identityType,
    String otp,
    String password,
    String confirmPassword,
    int isFirebaseOtp,
  ) async {
    _isLoading = true;
    update();

    try {
      final Response? response = await authRepo.resetPassword(
        identity,
        identityType,
        otp,
        password,
        confirmPassword,
        isFirebaseOtp,
      );

      if (response != null &&
          response.statusCode == 200 &&
          response.body["response_code"] == "default_password_reset_200") {
        Get.offNamed(RouteHelper.signIn);

        showCustomSnackBar(
          'password_changed_successfully'.tr,
          type: ToasterMessageType.success,
        );
      } else {
        showCustomSnackBar(
          response?.body?['message']?.toString() ??
              response?.statusText ??
              'verification_failed'.tr,
        );
      }
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // DELETE USER
  // ============================================================

  Future<void> removeUser() async {
    _isLoading = true;
    update();

    try {
      final Response response = await authRepo.deleteUser();

      if (response.statusCode == 200) {
        showCustomSnackBar(
          'your_account_remove_successfully'.tr,
          type: ToasterMessageType.success,
        );

        await clearSharedData();

        Get.offAllNamed(RouteHelper.getSignInRoute(RouteHelper.splash));
      } else {
        Get.back();
        ApiChecker.checkApi(response);
      }
    } finally {
      _isLoading = false;
      update();
    }
  }

  // ============================================================
  // OTP ERROR HANDLING
  // ============================================================

  ResponseModel _checkWrongOtp(Response response) {
    // Backend uses 401/403 for rejected OTP.
    if (response.statusCode == 401 || response.statusCode == 403) {
      _isWrongOtpSubmitted = true;
    }

    String responseText;

    if (response.statusCode == 500) {
      responseText = "Internal Server Error";
    } else if (response.body is Map && response.body["message"] != null) {
      responseText = response.body["message"].toString();
    } else if (response.statusText != null && response.statusText!.isNotEmpty) {
      responseText = response.statusText!;
    } else {
      responseText = "verification_failed".tr;
    }

    debugPrint('OTP ERROR ${response.statusCode}: $responseText');

    return ResponseModel(false, responseText);
  }

  // ============================================================
  // UI STATE
  // ============================================================

  void updateVerificationCode(String query) {
    _verificationCode = query;
    _isWrongOtpSubmitted = false;
    update();
  }

  void updateWrongVerificationCodeStatus({
    bool value = false,
    bool shouldUpdate = false,
  }) {
    _isWrongOtpSubmitted = value;

    if (shouldUpdate) {
      update();
    }
  }

  // ============================================================
  // LOGIN SETTINGS
  // ============================================================

  void toggleSelectedLoginMedium({
    required LoginMedium loginMedium,
    bool isUpdate = true,
  }) {
    _selectedLoginMedium = loginMedium;

    if (isUpdate) {
      update();
    }
  }

  void toggleIsNumberLogin({bool? value, bool isUpdate = true}) {
    if (value == null) {
      _isNumberLogin = !_isNumberLogin;
    } else {
      _isNumberLogin = value;
    }

    initCountryCode();

    if (isUpdate) {
      update();
    }
  }

  // ============================================================
  // NOTIFICATIONS
  // ============================================================

  bool isNotificationActive() {
    return authRepo.isNotificationActive();
  }

  void toggleNotificationSound() {
    authRepo.toggleNotificationSound(!isNotificationActive());

    update();
  }

  // ============================================================
  // SESSION
  // ============================================================

  bool isLoggedIn() {
    return authRepo.isLoggedIn();
  }

  bool isDemoUser() {
    return authRepo.getUserToken().startsWith("demo_");
  }

  Future<bool> clearSharedData() async {
    final bool isCleared = await authRepo.clearSharedData();

    if (Get.isRegistered<UserProfileController>()) {
      Get.find<UserProfileController>().clearUserProfileData();
    }

    update();
    return isCleared;
  }

  // ============================================================
  // REMEMBER ME
  // ============================================================

  void toggleRememberMe() {
    _isActiveRememberMe = !_isActiveRememberMe!;

    authRepo.setRememberMeValue(_isActiveRememberMe!);

    update();
  }

  bool? getRememberMeValue() {
    return authRepo.getRememberMeValue();
  }

  String getUserNumber() {
    return authRepo.getUserNumber();
  }

  String getUserPassword() {
    return authRepo.getUserPassword();
  }

  // ============================================================
  // TOKEN
  // ============================================================

  Future<void> updateToken() async {
    await authRepo.updateToken();
  }

  void unsubscribeToken() async {
    await authRepo.unsubscribeToken();
  }

  void resetAuthLoading() {
    _isLoading = false;
    _isResendLoading = false;
    update();
  }

  // ============================================================
  // COUNTRY CODE
  // ============================================================

  void initCountryCode({String? countryCode}) {
    countryDialCode =
        countryCode ??
        CountryCode.fromCountryCode(
          Get.find<SplashController>().configModel.content?.countryCode ?? "IN",
        ).dialCode ??
        "+91";
  }
}
