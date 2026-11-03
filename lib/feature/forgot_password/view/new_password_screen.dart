import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';

class NewPassScreen extends StatefulWidget {
  final String identity;
  final String identityType;
  final String otp;
  final int isFirebaseOtp;

  const NewPassScreen({
    super.key,
    required this.identity,
    required this.otp,
    required this.identityType,
    required this.isFirebaseOtp,
  });

  @override
  State<NewPassScreen> createState() => _NewPassScreenState();
}

class _NewPassScreenState extends State<NewPassScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final FocusNode _newPasswordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _newPasswordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (formKey.currentState!.validate()) {
      Get.find<AuthController>().resetPassword(
        widget.identity,
        widget.identityType,
        widget.otp,
        _newPasswordController.text.trim(),
        _confirmPasswordController.text.trim(),
        widget.isFirebaseOtp,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: CustomAppBar(
        title: "change_password".tr,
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

                          // Shield Badge Graphic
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
                              Icons.security_rounded,
                              size: 42,
                              color: D360Colors.blue600,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Header Title
                          Text(
                            "create_new_password".trTitle,
                            style: robotoBold.copyWith(
                              fontSize: 22,
                              color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),

                          // Subtitle
                          Text(
                            "enter_new_password_hint".tr,
                            style: robotoRegular.copyWith(
                              fontSize: 14,
                              color: isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 36),

                          // New Password
                          AppAuthTextField(
                            label: 'New_Password'.tr,
                            hintText: "••••••••",
                            controller: _newPasswordController,
                            focusNode: _newPasswordFocus,
                            nextFocus: _confirmPasswordFocus,
                            inputType: TextInputType.visiblePassword,
                            isPassword: true,
                            prefixIcon: Icons.lock_outline_rounded,
                            isRequired: true,
                            validator: (value) {
                              return (value == null || value.isEmpty)
                                  ? "field_cannot_be_empty".tr
                                  : value.length < 8
                                      ? "password_should_be".tr
                                      : null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Confirm New Password
                          AppAuthTextField(
                            label: "Confirm_New_Password".tr,
                            hintText: "••••••••",
                            controller: _confirmPasswordController,
                            focusNode: _confirmPasswordFocus,
                            inputType: TextInputType.visiblePassword,
                            inputAction: TextInputAction.done,
                            isPassword: true,
                            prefixIcon: Icons.lock_outline_rounded,
                            isRequired: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "field_cannot_be_empty".tr;
                              }
                              if (value != _newPasswordController.text) {
                                return "confirm_password_does_not_matched".tr;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Submit CTA
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 8),
                    child: GetBuilder<AuthController>(
                      builder: (controller) {
                        return CustomButton(
                          fontSize: Dimensions.fontSizeDefault,
                          btnTxt: "change_password".tr,
                          isLoading: controller.isLoading!,
                          onPressed: _resetPassword,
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
