import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class AuthRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  AuthRepo({required this.apiClient, required this.sharedPreferences});

  Future<Response?> registration({
    required SignUpBody signUpBody,
    required List<MultipartBody> identityImage,
    XFile? profileImage,
    XFile? coverImage,
  }) async {
    debugPrint('');
    debugPrint('========== AUTH REPO: REGISTRATION ==========');
    debugPrint('Register URI: ${AppConstants.registerUri}');
    debugPrint('Request body: ${signUpBody.toJson()}');
    debugPrint('Identity images count: ${identityImage.length}');
    debugPrint('Profile image: ${profileImage?.path}');
    debugPrint('Cover image: ${coverImage?.path}');

    final List<MultipartBody> imageList = identityImage.toList();

    if (coverImage != null) {
      imageList.add(MultipartBody('cover_image', coverImage));
    }

    debugPrint('Multipart image count: ${imageList.length}');
    debugPrint('=============================================');

    try {
      Response? response;

      if (profileImage != null) {
        response = await apiClient.postMultipartData(
          AppConstants.registerUri,
          signUpBody.toJson(),
          imageList,
          MultipartBody('logo', profileImage),
        );
      } else {
        response = await apiClient.postMultipartData(
          AppConstants.registerUri,
          signUpBody.toJson(),
          imageList,
          null,
        );
      }

      debugPrint('');
      debugPrint('========== AUTH REPO: RESPONSE ==========');
      debugPrint('Status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      debugPrint('Response status text: ${response.statusText}');
      debugPrint('=========================================');

      return response;
    } catch (e, stackTrace) {
      debugPrint('');
      debugPrint('========== AUTH REPO: EXCEPTION ==========');
      debugPrint('Error: $e');
      debugPrint('Stack trace: $stackTrace');
      debugPrint('==========================================');

      rethrow;
    }
  }

  Future<Response?> login({
    required String emailOrPassword,
    required String password,
    required String type,
  }) async {
    return await apiClient.postData(AppConstants.loginUri, {
      "email_or_phone": emailOrPassword,
      "password": password,
      "type": type,
    });
  }

  Future<Response> deleteUser() async {
    return await apiClient.deleteData(AppConstants.providerRemove);
  }

Future<Response> checkExistingUser(
  String identity,
  String identityType,
) async {
  final Map<String, dynamic> body = {
    "identity": identity,
    "identity_type": identityType,

    // Captain must be registered as a provider.
    "user_type": "provider-admin",
  };

  if (identityType == 'phone') {
    body['phone'] = identity;
  } else if (identityType == 'email') {
    body['email'] = identity;
  }

  debugPrint('========== CAPTAIN ACCOUNT CHECK ==========');
  debugPrint('Identity type: $identityType');
  debugPrint('User type: ${body["user_type"]}');
  debugPrint('Endpoint: ${AppConstants.checkExistingUser}');

  return await apiClient.postData(
    AppConstants.checkExistingUser,
    body,
  );
}

  Future<Response> sendOtpForVerificationScreen(
    String identity,
    String type, {
    int checkUser = 1,
  }) async {
    return await apiClient.postData(AppConstants.sendOtpForVerification, {
      "identity": identity,
      "identity_type": type,
      "check_user": checkUser,
    });
  }

  Future<Response?> verifyOtpForPhoneOtpLogin(String? phone, String otp) async {
    return await apiClient.postData(AppConstants.phoneOtpVerification, {
      "phone": phone,
      "otp": otp,
    });
  }

  Future<Response> sendOtpForForgetPassword(
    String identity,
    String identityType,
  ) async {
    return await apiClient.postData(AppConstants.sendOtpForForgetPassword, {
      "identity": identity,
      "identity_type": identityType,
    });
  }

  Future<Response?> verifyOtpForVerificationScreen(
    String? identity,
    String identityType,
    String otp,
  ) async {
    return await apiClient.postData(
      AppConstants.verifyOtpForVerificationScreen,
      {"identity": identity, "otp": otp, "identity_type": identityType},
    );
  }

  Future<Response?> verifyOtpForFirebaseOtpLogin({
    String? session,
    String? phone,
    String? code,
  }) async {
    return await apiClient.postData(AppConstants.firebaseOtpVerify, {
      "sessionInfo": session,
      "phoneNumber": phone,
      "code": code,
      "user_type": "provider-admin",
    });
  }

  Future<Response> verifyOtpForForgetPassword(
    String identity,
    String identityType,
    String otp,
  ) async {
    return await apiClient.postData(
      AppConstants.verifyOtpForForgetPasswordScreen,
      {"identity": identity, "otp": otp, "identity_type": identityType},
    );
  }

  Future<Response?> resetPassword(
    String identity,
    String identityType,
    String otp,
    String password,
    String confirmPassword,
    int isFirebaseOtp,
  ) async {
    return await apiClient.putData(AppConstants.resetPasswordUri, {
      "_method": "put",
      "identity": identity,
      "identity_type": identityType,
      "otp": otp,
      "password": password,
      "confirm_password": confirmPassword,
      "is_firebase_otp": isFirebaseOtp,
    });
  }

  Future<Response?> updateToken() async {
    String? deviceToken;

    if (GetPlatform.isIOS) {
      FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      NotificationSettings settings = await FirebaseMessaging.instance
          .requestPermission(
            alert: true,
            announcement: false,
            badge: true,
            carPlay: false,
            criticalAlert: false,
            provisional: false,
            sound: true,
          );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        deviceToken = await _saveDeviceToken();
      }
    } else {
      deviceToken = await _saveDeviceToken();
    }

    FirebaseMessaging.instance.subscribeToTopic(AppConstants.topic);

    FirebaseMessaging.instance.subscribeToTopic(
      '${AppConstants.topic}-${Get.find<UserProfileController>().myZoneId}',
    );

    return await apiClient.postData(AppConstants.tokenUrl, {
      "_method": "put",
      "fcm_token": deviceToken,
    });
  }

  Future<String?> _saveDeviceToken() async {
    String? deviceToken = '@';

    if (!GetPlatform.isWeb) {
      try {
        deviceToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print('token error : $e');
        }
      }
    }

    if (deviceToken != null) {
      if (kDebugMode) {
        print('--------Device Token---------- $deviceToken');
      }
    }

    return deviceToken;
  }

  Future<void> unsubscribeToken() async {
    if (GetPlatform.isAndroid) {
      FirebaseMessaging.instance.unsubscribeFromTopic(
        '${AppConstants.topic}-${Get.find<UserProfileController>().myZoneId}',
      );

      apiClient.postData(AppConstants.tokenUrl, {
        "_method": "put",
        "fcm_token": "@",
      });
    }
  }

  Future<bool?> saveUserToken(String token) async {
    apiClient.token = token;
    apiClient.updateHeader(
      token,
      sharedPreferences.getString(AppConstants.languageCode),
    );

    return await sharedPreferences.setString(AppConstants.token, token);
  }

  String getUserToken() {
    return sharedPreferences.getString(AppConstants.token) ?? "";
  }

  bool isLoggedIn() {
    return sharedPreferences.containsKey(AppConstants.token);
  }

  Future<bool> clearSharedData() async {
    await sharedPreferences.remove(AppConstants.token);
    await sharedPreferences.remove(AppConstants.userAddress);

    final String? zoneId = Get.isRegistered<UserProfileController>()
        ? Get.find<UserProfileController>().myZoneId
        : null;

    apiClient.token = null;
    apiClient.updateHeader(null, null);

    if (GetPlatform.isAndroid) {
      Future(() async {
        try {
          await FirebaseMessaging.instance.unsubscribeFromTopic(
            AppConstants.topic,
          );

          if (zoneId != null && zoneId.isNotEmpty) {
            await FirebaseMessaging.instance.unsubscribeFromTopic(
              '${AppConstants.topic}-$zoneId',
            );
          }

          await apiClient.postData(AppConstants.tokenUrl, {
            "_method": "put",
            "fcm_token": "@",
          });
        } catch (e) {
          debugPrint('Logout notification cleanup failed: $e');
        }
      });
    }

    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {}

    return true;
  }

  Future<void> saveUserNumberAndPassword(String number, String password) async {
    try {
      await sharedPreferences.setString(AppConstants.userPassword, password);

      await sharedPreferences.setString(AppConstants.userNumber, number);
    } catch (e) {
      rethrow;
    }
  }

  void toggleNotificationSound(bool isNotification) {
    sharedPreferences.setBool(AppConstants.notification, isNotification);
  }

  bool isNotificationActive() {
    return sharedPreferences.getBool(AppConstants.notification) ?? true;
  }

  Future<bool> clearUserNumberAndPassword() async {
    await sharedPreferences.remove(AppConstants.userPassword);

    return await sharedPreferences.remove(AppConstants.userNumber);
  }

  Future<Response?> getZonesDataList() async {
    return await apiClient.getData(
      '${AppConstants.zoneUrl}?limit=200&offset=1',
    );
  }

  String getUserNumber() {
    return sharedPreferences.getString(AppConstants.userNumber) ?? "";
  }

  String getUserPassword() {
    return sharedPreferences.getString(AppConstants.userPassword) ?? "";
  }

  void setRememberMeValue(bool rememberMeValue) {
    sharedPreferences.setBool(AppConstants.isRememberActive, rememberMeValue);
  }

  bool? getRememberMeValue() {
    return sharedPreferences.getBool(AppConstants.isRememberActive);
  }
}
