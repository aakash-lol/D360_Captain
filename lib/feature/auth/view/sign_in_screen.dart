import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';

class SignInScreen extends StatefulWidget {
  final bool exitFromApp;

  const SignInScreen({super.key, required this.exitFromApp});

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends State<SignInScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();

  bool _canExit = GetPlatform.isWeb;
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  // Show a dialog when the phone number is not registered.
  Future<void> _showRegisterPrompt() async {
    if (!mounted) return;

    showCustomSnackBar(
      'This number is not registered. Please register first.',
      type: ToasterMessageType.info,
    );

    final bool? shouldRegister = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Number Not Registered'),
        content: const Text(
          'This phone number is not registered. '
          'Please register first to continue.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Register Now'),
          ),
        ],
      ),
      barrierDismissible: false,
    );

    if (!mounted) return;

    if (shouldRegister == true) {
      Get.toNamed(RouteHelper.signUp);
    }
  }

  @override
  void initState() {
    super.initState();

    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));

    _animCtrl.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      Get.find<AuthController>().resetAuthLoading();

      final splashController = Get.find<SplashController>();

      final int otpLogin =
          splashController.loginSetup?.loginOption?.otpLogin ??
          splashController.configModel.content?.firebaseOtpVerification ??
          1;

      Get.find<AuthController>().toggleSelectedLoginMedium(
        loginMedium: otpLogin == 1 ? LoginMedium.otp : LoginMedium.manual,
        isUpdate: true,
      );
    });

    _initializeController();
    _requestNotificationPermission();
  }

  @override
  void dispose() {
    _animCtrl.dispose();

    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();

    _emailFocus.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();

    super.dispose();
  }

  Future<void> _requestNotificationPermission() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      await FirebaseMessaging.instance.requestPermission();
    }
  }

  void _initializeController() {
    final authController = Get.find<AuthController>();
    final splashController = Get.find<SplashController>();

    final String savedNumber = authController.getUserNumber();

    final String phoneWithoutCountryCode = ValidationHelper.getValidPhone(
      savedNumber,
    );

    final String countryCode = ValidationHelper.getCountryCode(savedNumber);

    final String configCountryCode =
        splashController.configModel.content?.countryCode ?? 'IN';

    final String defaultDialCode = countryCode.isNotEmpty
        ? countryCode
        : (CountryCode.fromCountryCode(configCountryCode).dialCode ?? '+91');

    authController.countryDialCode = defaultDialCode;

    final int otpLogin =
        splashController.loginSetup?.loginOption?.otpLogin ??
        splashController.configModel.content?.firebaseOtpVerification ??
        1;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (otpLogin == 1) {
        authController.toggleIsNumberLogin(value: true);

        authController.initCountryCode(
          countryCode: countryCode.isNotEmpty ? countryCode : null,
        );

        _emailController.text = phoneWithoutCountryCode;
        _passwordController.clear();
      } else {
        if (countryCode.isNotEmpty && phoneWithoutCountryCode.isNotEmpty) {
          authController.toggleIsNumberLogin(value: true);
        } else {
          authController.toggleIsNumberLogin(value: false);
        }

        authController.initCountryCode(
          countryCode: countryCode.isNotEmpty ? countryCode : null,
        );

        _emailController.text = phoneWithoutCountryCode.isNotEmpty
            ? phoneWithoutCountryCode
            : authController.isNumberLogin
            ? ''
            : authController.getUserNumber();

        _passwordController.text = authController.getUserPassword();
      }
    });
  }

  // Main login handler.
  Future<void> _login(
    AuthController authController,
    dynamic manualLogin,
    dynamic otpLogin,
  ) async {
    if (signInFormKey.currentState?.validate() != true) {
      return;
    }

    final bool isOtpMode =
        authController.selectedLoginMedium == LoginMedium.otp ||
        (manualLogin == 0 && otpLogin == 1);

    if (isOtpMode) {
      String rawPhone = _phoneController.text.trim();

      if (rawPhone.length > 10) {
        rawPhone = rawPhone.substring(rawPhone.length - 10);
      }

      String phone = ValidationHelper.getValidPhone(
        authController.countryDialCode + rawPhone,
        withCountryCode: true,
      );

      if (phone.isEmpty) {
        phone = '${authController.countryDialCode}$rawPhone';
      }

      const SendOtpType type = SendOtpType.firebase;

      try {
        // final bool isRegistered = await authController
        //     .isOtpLoginIdentityRegistered(
        //       identity: phone,
        //       identityType: 'phone',
        //     );

        // if (!mounted) return;

        // if (!isRegistered) {
        //   await _showRegisterPrompt();
        //   return;
        // }

        final status = await authController.sendVerificationCode(
          identity: phone,
          identityType: 'phone',
          type: type,
          checkUser: 1,
          fromPage: 'firebase-otp',
        );

        if (!mounted) return;

        if (status == null) {
          return;
        }

        if (status.isSuccess == true) {
          Get.toNamed(
            RouteHelper.getVerificationRoute(
              identity: phone,
              identityType: 'phone',
              fromPage: 'firebase-otp',
              firebaseSession: status.message,
            ),
          );
          return;
        }

        final String message = status.message?.toString() ?? '';

        if (authController.isUnregisteredMessage(message)) {
          await _showRegisterPrompt();
        } else {
          showCustomSnackBar(
            message.isNotEmpty
                ? message.capitalizeFirst ?? message
                : 'Unable to send OTP. Please try again.',
            type: ToasterMessageType.error,
          );
        }
      } catch (e) {
        authController.resetAuthLoading();

        if (!mounted) return;

        showCustomSnackBar(
          'Unable to send OTP. Please try again.',
          type: ToasterMessageType.error,
        );
      }
    } else {
      final String input = _emailController.text.trim();

      final bool isEmail = GetUtils.isEmail(input);

      final String phone = isEmail
          ? ''
          : ValidationHelper.getValidPhone(
              authController.countryDialCode + input,
              withCountryCode: true,
            );

      await authController.login(
        phone.isNotEmpty ? phone : input,
        _passwordController.text.trim(),
        phone.isNotEmpty ? 'phone' : 'email',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Size size = MediaQuery.of(context).size;

    return CustomPopScopeWidget(
      onPopInvoked: () {
        if (_canExit) {
          SystemNavigator.pop();
        } else {
          showCustomSnackBar(
            'back_press_again_to_exit'.tr,
            type: ToasterMessageType.info,
          );

          _canExit = true;

          Timer(const Duration(seconds: 2), () => _canExit = false);
        }
      },
      child: Scaffold(
        backgroundColor: isDark
            ? D360Colors.blackBase
            : D360Colors.backgroundGray,
        body: Stack(
          children: [
            // Top brand hero.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: (size.height * 0.32).clamp(210.0, 280.0),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF090D1A), Color(0xFF0F1A3A)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF111111),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.15),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/images/captainlogoo.png',
                              width: 130,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'welcome_back'.trTitle,
                            style: robotoBold.copyWith(
                              color: Colors.white,
                              fontSize: 22,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'sign_in_to_manage_your_bookings'.trTitle,
                            style: robotoRegular.copyWith(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Form sheet.
            Positioned(
              top: (size.height * 0.28).clamp(180.0, 250.0),
              left: 0,
              right: 0,
              bottom: 0,
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SlideTransition(
                  position: _slideAnim,
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 550),
                      decoration: BoxDecoration(
                        color: isDark
                            ? D360Colors.darkCard
                            : D360Colors.cardWhite,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(28),
                          topRight: Radius.circular(28),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 20,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                        child: GetBuilder<SplashController>(
                          builder: (splashController) {
                            return GetBuilder<AuthController>(
                              builder: (authController) {
                                final loginSetup = splashController.loginSetup;

                                final int otpLogin =
                                    loginSetup?.loginOption?.otpLogin ??
                                    splashController
                                        .configModel
                                        .content
                                        ?.firebaseOtpVerification ??
                                    1;

                                final int manualLogin =
                                    loginSetup?.loginOption?.manualLogin ?? 1;

                                final bool isOtpMode =
                                    authController.selectedLoginMedium ==
                                        LoginMedium.otp ||
                                    (manualLogin == 0 && otpLogin == 1);

                                return Form(
                                  key: signInFormKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        isOtpMode
                                            ? 'login_with_otp'.trTitle
                                            : 'sign_in'.trTitle,
                                        style: robotoBold.copyWith(
                                          color: isDark
                                              ? Colors.white
                                              : D360Colors.textPrimaryLight,
                                          fontSize: 20,
                                        ),
                                      ),

                                      const SizedBox(height: 16),

                                      // Login mode selector.
                                      if (manualLogin == 1 &&
                                          otpLogin == 1) ...[
                                        Container(
                                          margin: const EdgeInsets.only(
                                            bottom: 24,
                                          ),
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? Colors.grey[850]
                                                : Colors.grey[100],
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    authController
                                                        .toggleSelectedLoginMedium(
                                                          loginMedium:
                                                              LoginMedium
                                                                  .manual,
                                                        );

                                                    authController
                                                        .toggleIsNumberLogin(
                                                          value: false,
                                                        );

                                                    _emailController.text =
                                                        authController
                                                            .getUserNumber();

                                                    _passwordController.text =
                                                        authController
                                                            .getUserPassword();
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 10,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: !isOtpMode
                                                          ? (isDark
                                                                ? D360Colors
                                                                      .blue600
                                                                : Colors.white)
                                                          : Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      boxShadow: !isOtpMode
                                                          ? [
                                                              BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withValues(
                                                                      alpha:
                                                                          0.05,
                                                                    ),
                                                                blurRadius: 4,
                                                                offset:
                                                                    const Offset(
                                                                      0,
                                                                      2,
                                                                    ),
                                                              ),
                                                            ]
                                                          : null,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'Email & Password',
                                                        style: robotoMedium.copyWith(
                                                          color: !isOtpMode
                                                              ? (isDark
                                                                    ? Colors
                                                                          .white
                                                                    : D360Colors
                                                                          .blue600)
                                                              : (isDark
                                                                    ? D360Colors
                                                                          .mediumGray
                                                                    : D360Colors
                                                                          .textSecondaryLight),
                                                          fontSize: 14,
                                                          fontWeight: !isOtpMode
                                                              ? FontWeight.bold
                                                              : FontWeight
                                                                    .normal,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    authController
                                                        .toggleSelectedLoginMedium(
                                                          loginMedium:
                                                              LoginMedium.otp,
                                                        );

                                                    authController
                                                        .toggleIsNumberLogin(
                                                          value: true,
                                                        );

                                                    _emailController.clear();

                                                    _passwordController.clear();

                                                    _phoneController.clear();
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 10,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: isOtpMode
                                                          ? (isDark
                                                                ? D360Colors
                                                                      .blue600
                                                                : Colors.white)
                                                          : Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      boxShadow: isOtpMode
                                                          ? [
                                                              BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withValues(
                                                                      alpha:
                                                                          0.05,
                                                                    ),
                                                                blurRadius: 4,
                                                                offset:
                                                                    const Offset(
                                                                      0,
                                                                      2,
                                                                    ),
                                                              ),
                                                            ]
                                                          : null,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'Phone OTP',
                                                        style: robotoMedium.copyWith(
                                                          color: isOtpMode
                                                              ? (isDark
                                                                    ? Colors
                                                                          .white
                                                                    : D360Colors
                                                                          .blue600)
                                                              : (isDark
                                                                    ? D360Colors
                                                                          .mediumGray
                                                                    : D360Colors
                                                                          .textSecondaryLight),
                                                          fontSize: 14,
                                                          fontWeight: isOtpMode
                                                              ? FontWeight.bold
                                                              : FontWeight
                                                                    .normal,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],

                                      // Phone OTP form.
                                      if (isOtpMode) ...[
                                        AppAuthTextField(
                                          label: 'phone_number'.tr,
                                          hintText:
                                              'please_enter_phone_number'.tr,
                                          controller: _phoneController,
                                          focusNode: _phoneFocus,
                                          inputType: TextInputType.phone,
                                          prefixIcon: Icons.phone_outlined,
                                          countryDialCode:
                                              authController.countryDialCode,
                                          onCountryChanged: (CountryCode code) {
                                            final String? dial = code.dialCode;

                                            if (dial != null &&
                                                dial.isNotEmpty) {
                                              authController.countryDialCode =
                                                  dial;
                                            }
                                          },
                                          validator: (String? value) {
                                            String val = (value ?? '').trim();

                                            if (val.length > 10) {
                                              val = val.substring(
                                                val.length - 10,
                                              );
                                            }

                                            final String phone =
                                                ValidationHelper.getValidPhone(
                                                  authController
                                                          .countryDialCode +
                                                      val,
                                                  withCountryCode: true,
                                                );

                                            if (phone.isEmpty) {
                                              final String digits = val
                                                  .replaceAll(
                                                    RegExp(r'[^0-9]'),
                                                    '',
                                                  );

                                              if (digits.length >= 8 &&
                                                  digits.length <= 15) {
                                                return null;
                                              }

                                              return 'enter_valid_phone_number'
                                                  .tr;
                                            }

                                            return null;
                                          },
                                        ),

                                        const SizedBox(height: 16),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                              onTap: () => authController
                                                  .toggleRememberMe(),
                                              child: Row(
                                                children: [
                                                  SizedBox(
                                                    width: 20,
                                                    height: 20,
                                                    child: Checkbox(
                                                      activeColor:
                                                          D360Colors.blue600,
                                                      checkColor: Colors.white,
                                                      value: authController
                                                          .isActiveRememberMe,
                                                      onChanged: (bool? isChecked) {
                                                        authController
                                                            .toggleRememberMe();
                                                      },
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              4,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'remember_me'.tr,
                                                    style: robotoRegular.copyWith(
                                                      fontSize: 13,
                                                      color: isDark
                                                          ? D360Colors
                                                                .mediumGray
                                                          : D360Colors
                                                                .textSecondaryLight,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 28),

                                        CustomButton(
                                          btnTxt: 'get_otp'.tr,
                                          isLoading: authController.isLoading,
                                          onPressed: () => _login(
                                            authController,
                                            manualLogin,
                                            otpLogin,
                                          ),
                                        ),
                                      ]
                                      // Email and password form.
                                      else ...[
                                        AppAuthTextField(
                                          label: 'email_address'.tr,
                                          hintText: 'enter_email_address'.tr,
                                          controller: _emailController,
                                          focusNode: _emailFocus,
                                          nextFocus: _passwordFocus,
                                          inputType: TextInputType.emailAddress,
                                          prefixIcon: Icons.email_outlined,
                                          validator: (String? value) {
                                            if (!GetUtils.isEmail(
                                              value ?? '',
                                            )) {
                                              return 'enter_email_address'.tr;
                                            }

                                            return null;
                                          },
                                        ),

                                        const SizedBox(height: 16),

                                        AppAuthTextField(
                                          label: 'password'.tr,
                                          hintText: '••••••••',
                                          controller: _passwordController,
                                          focusNode: _passwordFocus,
                                          inputType:
                                              TextInputType.visiblePassword,
                                          isPassword: true,
                                          prefixIcon:
                                              Icons.lock_outline_rounded,
                                          inputAction: TextInputAction.done,
                                          validator: (String? value) =>
                                              FormValidationHelper()
                                                  .isValidPassword(value),
                                        ),

                                        const SizedBox(height: 16),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                              onTap: () => authController
                                                  .toggleRememberMe(),
                                              child: Row(
                                                children: [
                                                  SizedBox(
                                                    width: 20,
                                                    height: 20,
                                                    child: Checkbox(
                                                      activeColor:
                                                          D360Colors.blue600,
                                                      checkColor: Colors.white,
                                                      value: authController
                                                          .isActiveRememberMe,
                                                      onChanged: (bool? isChecked) {
                                                        authController
                                                            .toggleRememberMe();
                                                      },
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              4,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'remember_me'.tr,
                                                    style: robotoRegular.copyWith(
                                                      fontSize: 13,
                                                      color: isDark
                                                          ? D360Colors
                                                                .mediumGray
                                                          : D360Colors
                                                                .textSecondaryLight,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () => Get.toNamed(
                                                RouteHelper.getSendOtpScreen(),
                                              ),
                                              child: Text(
                                                'forgot_password?'.tr,
                                                style: robotoMedium.copyWith(
                                                  fontSize: 13,
                                                  color: D360Colors.blue600,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 28),

                                        CustomButton(
                                          btnTxt: 'sign_in'.tr,
                                          isLoading: authController.isLoading,
                                          onPressed: () => _login(
                                            authController,
                                            manualLogin,
                                            otpLogin,
                                          ),
                                        ),
                                      ],

                                      // Registration link.
                                      if (splashController
                                              .configModel
                                              .content
                                              ?.providerSelfRegistration ==
                                          1) ...[
                                        const SizedBox(height: 20),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '${'do_not_have_an_account'.tr} ',
                                              style: robotoRegular.copyWith(
                                                fontSize: 13,
                                                color: isDark
                                                    ? D360Colors.mediumGray
                                                    : D360Colors
                                                          .textSecondaryLight,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () => Get.toNamed(
                                                RouteHelper.signUp,
                                              ),
                                              child: Text(
                                                'register_here'.tr,
                                                style: robotoBold.copyWith(
                                                  color: D360Colors.blue600,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
