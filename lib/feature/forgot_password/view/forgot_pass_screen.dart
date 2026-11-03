import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';

class ForgetPassScreen extends StatefulWidget {
  const ForgetPassScreen({super.key});

  @override
  State<ForgetPassScreen> createState() => _ForgetPassScreenState();
}

class _ForgetPassScreenState extends State<ForgetPassScreen> {
  final TextEditingController _identityController = TextEditingController();
  final FocusNode _identityFocus = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String countryDialCode = "+880";
  bool _isNumberLogin = false;
  String _forgetPasswordMethod = "email";

  @override
  void initState() {
    super.initState();
    final config = Get.find<SplashController>().configModel.content;
    countryDialCode = CountryCode.fromCountryCode(config?.countryCode ?? "BD").dialCode ?? "+880";

    if (config?.forgetPasswordVerificationMethod?.phone == 1 &&
        config?.forgetPasswordVerificationMethod?.email == 1) {
      _forgetPasswordMethod = "both";
    } else if (config?.forgetPasswordVerificationMethod?.phone == 1) {
      _forgetPasswordMethod = "phone";
    } else {
      _forgetPasswordMethod = "email";
    }

    _toggleIsNumberLogin(value: false, isUpdate: false);
  }

  @override
  void dispose() {
    _identityController.dispose();
    _identityFocus.dispose();
    super.dispose();
  }

  void _toggleIsNumberLogin({bool? value, bool isUpdate = true}) {
    if (_forgetPasswordMethod == "both") {
      if (isUpdate) {
        setState(() {
          _isNumberLogin = value ?? !_isNumberLogin;
        });
      } else {
        _isNumberLogin = value ?? false;
      }
    } else if (_forgetPasswordMethod == "phone") {
      _isNumberLogin = true;
    } else {
      _isNumberLogin = false;
    }
  }

  void _forgetPass(AuthController authController) {
    if (!formKey.currentState!.validate()) return;

    String phone = ValidationHelper.getValidPhone(
      countryDialCode + _identityController.text.trim(),
      withCountryCode: true,
    );
    String identity = phone != "" ? phone : _identityController.text.trim();

    var config = Get.find<SplashController>().configModel.content;
    SendOtpType type = (config?.firebaseOtpVerification == 1 && phone != "")
        ? SendOtpType.firebase
        : SendOtpType.forgetPassword;

    authController
        .sendVerificationCode(
      identity: identity,
      identityType: phone != "" ? "phone" : "email",
      type: type,
      fromPage: "forget-password",
    )
        .then((status) {
      if (status != null && status.isSuccess!) {
        Get.toNamed(RouteHelper.getVerificationRoute(
          identity: identity,
          identityType: phone != "" ? "phone" : "email",
          fromPage: "forget-password",
          firebaseSession: type == SendOtpType.firebase ? status.message : null,
          showSignUpDialog: false,
        ));
      } else if (status != null) {
        showCustomSnackBar(status.message.toString().capitalizeFirst ?? "");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final String fieldTitle = _forgetPasswordMethod == "email"
        ? 'email'.tr
        : _forgetPasswordMethod == "phone"
            ? 'phone'.tr
            : 'email_or_phone'.tr;

    final String fieldHint = _forgetPasswordMethod == "email"
        ? 'enter_email_address'.tr
        : _forgetPasswordMethod == "phone"
            ? 'ex : 1234567890'.tr
            : 'enter_email_or_password'.tr;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: CustomAppBar(
        title: 'forgot_password'.tr.replaceAll("?", ""),
        onBackPressed: () => Get.back(),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 32),

                          // Hero Lock Graphic
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: D360Colors.blue50,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: D360Colors.blue200,
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.lock_reset_rounded,
                              size: 42,
                              color: D360Colors.blue600,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Title
                          Text(
                            'reset_your_password'.trTitle,
                            style: robotoBold.copyWith(
                              fontSize: 22,
                              color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),

                          // Subtitle
                          Text(
                            '${"please_enter_your".tr} ${fieldTitle.toLowerCase()} ${"to_receive_a_verification_code".tr}',
                            style: robotoRegular.copyWith(
                              fontSize: 14,
                              color: isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 36),

                          // Form Input Field
                          AppAuthTextField(
                            label: fieldTitle,
                            hintText: fieldHint,
                            controller: _identityController,
                            focusNode: _identityFocus,
                            inputType: _isNumberLogin
                                ? TextInputType.phone
                                : TextInputType.emailAddress,
                            prefixIcon: _isNumberLogin
                                ? Icons.phone_outlined
                                : Icons.email_outlined,
                            countryDialCode: (_forgetPasswordMethod != "email" && _isNumberLogin)
                                ? countryDialCode
                                : null,
                            onCountryChanged: (CountryCode code) {
                              final String? dial = code.dialCode;
                              if (dial != null && dial.isNotEmpty) {
                                countryDialCode = dial;
                              }
                            },
                            onChanged: (text) {
                              final numberRegExp = RegExp(r'^[+]?[0-9]+$');
                              if (text.isEmpty && _isNumberLogin) {
                                _toggleIsNumberLogin();
                              } else if (text.startsWith(numberRegExp) && !_isNumberLogin) {
                                _toggleIsNumberLogin();
                                _identityController.text = text.replaceAll("+", "");
                              }
                              final emailRegExp = RegExp(r'@');
                              if (text.contains(emailRegExp) && _isNumberLogin) {
                                _toggleIsNumberLogin();
                              }
                            },
                            validator: (value) {
                              final String input = value ?? '';
                              if (input.trim().isEmpty) {
                                return 'field_cannot_be_empty'.tr;
                              }
                              if (_isNumberLogin &&
                                  (_forgetPasswordMethod == "phone" || _forgetPasswordMethod == "both") &&
                                  ValidationHelper.getValidPhone(countryDialCode + input) == "") {
                                return "enter_valid_phone_number".tr;
                              }
                              if (_forgetPasswordMethod == "email" && !GetUtils.isEmail(input)) {
                                return "enter_valid_email_address".tr;
                              }
                              return (GetUtils.isPhoneNumber(input) || GetUtils.isEmail(input))
                                  ? null
                                  : 'enter_email_address_or_phone_number'.tr;
                            },
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Action Button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 8),
                    child: GetBuilder<AuthController>(
                      builder: (authController) {
                        return CustomButton(
                          btnTxt: "send_verification_code".tr,
                          isLoading: authController.isLoading!,
                          onPressed: () => _forgetPass(authController),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
