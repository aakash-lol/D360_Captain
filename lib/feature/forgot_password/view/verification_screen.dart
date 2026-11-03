import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class VerificationScreen extends StatefulWidget {
  final String? identity;
  final String fromPage;
  final String identityType;
  final String? firebaseSession;
  final bool showSignUpDialog;

  const VerificationScreen({
    super.key,
    this.identity,
    required this.fromPage,
    required this.identityType,
    required this.showSignUpDialog,
    this.firebaseSession,
  });

  @override
  VerificationScreenState createState() => VerificationScreenState();
}

class VerificationScreenState extends State<VerificationScreen> {
  String? _identity;
  Timer? _timer;
  int _seconds = 60;

  @override
  void initState() {
    super.initState();

    Get.find<AuthController>().updateWrongVerificationCodeStatus();

    if (widget.identityType == "phone" &&
        widget.identity != null &&
        !widget.identity!.startsWith('+')) {
      _identity = '+${widget.identity!.substring(1)}';
    } else {
      _identity = widget.identity;
    }

    _startTimer();
  }

  void _startTimer() {
    _seconds =
        Get.find<SplashController>().configModel.content?.sendOtpTimer ?? 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds <= 1) {
        timer.cancel();
        setState(() {
          _seconds = 0;
        });
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _resendCode(AuthController authController) {
    if (_seconds > 0) return;

    SendOtpType type = SendOtpType.forgetPassword;
    if (widget.fromPage == "verification") {
      type = SendOtpType.verification;
    } else if (widget.fromPage == "otp-login") {
      type = SendOtpType.verification;
    } else if (widget.fromPage == "firebase-otp") {
      type = SendOtpType.firebase;
    }

    authController
        .sendVerificationCode(
          identity: _identity!,
          identityType: widget.identityType,
          type: type,
          fromPage: widget.fromPage,
          checkUser: widget.fromPage == "otp-login" ? 0 : 1,
        )
        .then((status) {
          if (status != null && status.isSuccess!) {
            showCustomSnackBar(
              'otp_sent_successfully'.tr,
              type: ToasterMessageType.success,
            );
            _startTimer();
          } else if (status != null) {
            showCustomSnackBar(status.message.toString().capitalizeFirst ?? '');
          }
        });
  }

  void _otpVerify(
    String identity,
    String identityType,
    String otp,
    AuthController authController,
  ) {
    if (otp.length < 4) return;

    if (widget.fromPage == 'forget-password') {
      authController
          .verifyOtpForForgetPasswordScreen(identity, identityType, otp)
          .then((status) {
            if (status.isSuccess!) {
              Get.toNamed(
                RouteHelper.getChangePasswordRoute(
                  identity,
                  identityType,
                  otp,
                  0,
                ),
              );
            } else {
              showCustomSnackBar(status.message);
            }
          });
    } else if (widget.fromPage == 'otp-login') {
      authController.verifyOtpForPhoneOtpLogin(identity, otp);
    } else if (widget.fromPage == 'firebase-otp') {
      authController.verifyFirebaseOtpForLogin(
        session: widget.firebaseSession,
        phone: identity,
        code: otp,
      );
    } else {
      authController
          .verifyOtpForVerificationScreen(identity, identityType, otp)
          .then((status) {
            if (status.isSuccess!) {
              showCustomSnackBar(
                'verification_success'.tr,
                type: ToasterMessageType.success,
              );
              Get.offAllNamed(RouteHelper.getSignInRoute(RouteHelper.splash));
            } else {
              showCustomSnackBar(status.message);
            }
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Size size = MediaQuery.of(context).size;

    // Dynamically scale field dimensions to fit ANY screen size without overflow
    final double availableWidth = (size.width - 48.0 - 24.0).clamp(
      240.0,
      480.0,
    );
    final double boxWidth = (availableWidth / 6.0).clamp(34.0, 44.0);
    final double boxHeight = (boxWidth * 1.15).clamp(42.0, 52.0);

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
      appBar: CustomAppBar(
        title: 'otp_verification'.tr,
        onBackPressed: () => Get.back(),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GetBuilder<AuthController>(
              builder: (authController) {
                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 24),

                            // ── 1. High-Contrast Logo Badge Container ────────────────
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF090D1A),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.12),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                Images.logo,
                                width: 150,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Heading
                            Text(
                              'enter_verification_code'.tr,
                              style: robotoBold.copyWith(
                                fontSize: 22,
                                color: isDark
                                    ? Colors.white
                                    : D360Colors.textPrimaryLight,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),

                            // Subtitle with Obfuscated Identity
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: robotoRegular.copyWith(
                                  fontSize: 14,
                                  color: isDark
                                      ? D360Colors.mediumGray
                                      : D360Colors.textSecondaryLight,
                                  height: 1.4,
                                ),
                                children: [
                                  TextSpan(
                                    text:
                                        '${'we_have_sent_a_verification_code_to'.tr}\n',
                                  ),
                                  TextSpan(
                                    text: StringParser.obfuscateMiddle(
                                      _identity ?? "",
                                    ),
                                    style: robotoBold.copyWith(
                                      color: isDark
                                          ? Colors.white
                                          : D360Colors.textPrimaryLight,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),

                            // ── 2. Responsive Dynamic OTP Input Field (Zero Overflow) ───
                            SizedBox(
                              width: availableWidth,
                              child: PinCodeTextField(
                                length: 6,
                                appContext: context,
                                keyboardType: TextInputType.number,
                                animationType: AnimationType.fade,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                pinTheme: PinTheme(
                                  shape: PinCodeFieldShape.box,
                                  fieldHeight: boxHeight,
                                  fieldWidth: boxWidth,
                                  borderWidth: 1.5,
                                  activeBorderWidth: 1.5,
                                  inactiveBorderWidth: 1.0,
                                  errorBorderWidth: 1.5,
                                  borderRadius: BorderRadius.circular(10),
                                  selectedColor:
                                      authController.isWrongOtpSubmitted
                                      ? Theme.of(context).colorScheme.error
                                      : D360Colors.blue600,
                                  selectedFillColor: isDark
                                      ? D360Colors.darkSurfaceVariant
                                      : D360Colors.blue50,
                                  inactiveFillColor: isDark
                                      ? D360Colors.darkCard
                                      : D360Colors.cardWhite,
                                  inactiveColor: isDark
                                      ? D360Colors.cardBorder
                                      : D360Colors.cardBorder,
                                  activeColor:
                                      authController.isWrongOtpSubmitted
                                      ? Theme.of(context).colorScheme.error
                                      : D360Colors.blue600,
                                  activeFillColor: isDark
                                      ? D360Colors.darkCard
                                      : D360Colors.cardWhite,
                                ),
                                animationDuration: const Duration(
                                  milliseconds: 200,
                                ),
                                backgroundColor: Colors.transparent,
                                enableActiveFill: true,
                                onChanged: (value) {
                                  authController.updateVerificationCode(value);
                                },
                                onCompleted: (value) {
                                  authController.updateVerificationCode(value);
                                  _otpVerify(
                                    _identity!,
                                    widget.identityType,
                                    value,
                                    authController,
                                  );
                                },
                                beforeTextPaste: (text) => true,
                                pastedTextStyle: robotoBold.copyWith(
                                  color: isDark
                                      ? Colors.white
                                      : D360Colors.textPrimaryLight,
                                ),
                              ),
                            ),

                            if (authController.isWrongOtpSubmitted) ...[
                              const SizedBox(height: 10),
                              Text(
                                'incorrect_otp'.tr,
                                style: robotoMedium.copyWith(
                                  color: Theme.of(context).colorScheme.error,
                                  fontSize: 13,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],

                            const SizedBox(height: 28),

                            // Resend Code Section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'didnt_receive_the_code'.tr,
                                  style: robotoRegular.copyWith(
                                    fontSize: 14,
                                    color: isDark
                                        ? D360Colors.mediumGray
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                _seconds > 0
                                    ? Text(
                                        '(${_seconds}s)',
                                        style: robotoMedium.copyWith(
                                          fontSize: 14,
                                          color: D360Colors.blue600,
                                        ),
                                      )
                                    : TextButton(
                                        onPressed: () =>
                                            _resendCode(authController),
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: Text(
                                          'resend_it'.tr,
                                          style: robotoBold.copyWith(
                                            fontSize: 14,
                                            color: D360Colors.blue600,
                                          ),
                                        ),
                                      ),
                              ],
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),

                    // Sticky Bottom CTA Button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16, top: 8),
                      child: CustomButton(
                        btnTxt: 'verify'.tr,
                        isLoading: authController.isLoading,
                        onPressed: authController.verificationCode.length >= 4
                            ? () {
                                _otpVerify(
                                  _identity!,
                                  widget.identityType,
                                  authController.verificationCode,
                                  authController,
                                );
                              }
                            : null,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
