import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/feature/auth/widgets/app_choice_card.dart';

class SignUpStep1 extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const SignUpStep1({super.key, required this.formKey});

  @override
  State<SignUpStep1> createState() => _SignUpStep1State();
}

class _SignUpStep1State extends State<SignUpStep1> {
  final FocusNode _companyNameFocus = FocusNode();
  final FocusNode _companyPhoneFocus = FocusNode();
  final FocusNode _companyEmailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    _companyNameFocus.dispose();
    _companyPhoneFocus.dispose();
    _companyEmailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return GetBuilder<SignUpController>(
      builder: (signUpController) {
        return Form(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company / Individual Name
              AppAuthTextField(
                label: "Name".tr,
                hintText: "company_name_hint".tr,
                controller: signUpController.companyNameController,
                focusNode: _companyNameFocus,
                nextFocus: _companyPhoneFocus,
                capitalization: TextCapitalization.words,
                prefixIcon: Icons.business_rounded,
                isRequired: true,
                validator: (value) {
                  return (value == null || value.trim().isEmpty)
                      ? "company_name_hint".tr
                      : null;
                },
                onChanged: (value) {
                  signUpController.autoSaveContactPersonInfoAsGeneralInfo();
                },
              ),
              const SizedBox(height: 16),
              // Gender
FormField<String>(
  initialValue: signUpController.selectedGender,
  autovalidateMode: AutovalidateMode.onUserInteraction,
  validator: (_) => signUpController.selectedGender.isEmpty
      ? "fill_required_field".tr
      : null,
  builder: (field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "Gender",
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: isDark
                      ? Colors.white
                      : D360Colors.textPrimaryLight,
                ),
              ),
              TextSpan(
                text: " *",
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ...['male', 'female'].map(
          (g) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AppChoiceCard(
              title: g == 'male' ? 'Male' : 'Female',
              icon: g == 'male'
                  ? Icons.male_rounded
                  : Icons.female_rounded,
              isSelected: signUpController.selectedGender == g,
              onTap: () {
                signUpController.setGender(g);
                field.didChange(g);
              },
            ),
          ),
        ),
        if (field.hasError)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              field.errorText!,
              style: robotoRegular.copyWith(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  },
),
const SizedBox(height: 16),

              // Phone Number with Country Code
              AppAuthTextField(
                label: "phone".tr,
                // hintText: 'ex : 123456789'.tr,
                hintText: 'e.g. 98765 43210',
                controller: signUpController.companyPhoneController,
                focusNode: _companyPhoneFocus,
                nextFocus: _companyEmailFocus,
                inputType: TextInputType.phone,
                prefixIcon: Icons.phone_outlined,
                isRequired: true,
                countryDialCode: signUpController.countryDialCode,
                onCountryChanged: (CountryCode countryCode) {
                  signUpController.countryDialCode = countryCode.dialCode!;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'phone_number_hint'.tr;
                  } else {
                    return FormValidationHelper().isValidPhone(
                      signUpController.countryDialCode + value,
                    );
                  }
                },
                onChanged: (value) {
                  signUpController.autoSaveContactPersonInfoAsGeneralInfo();
                },
              ),
              const SizedBox(height: 16),

              // Email Address
              AppAuthTextField(
                label: "email".tr,
                // hintText: 'enter_company_email_address'.tr,
                hintText: 'email'.tr,
                controller: signUpController.companyEmailController,
                focusNode: _companyEmailFocus,
                nextFocus: _passwordFocus,
                inputType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
                isRequired: true,
                validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return null;
  }
  return FormValidationHelper().isValidEmail(value.trim());
},
                onChanged: (value) {
                  signUpController.autoSaveContactPersonInfoAsGeneralInfo();
                },
              ),
              const SizedBox(height: 16),

              // Password
              AppAuthTextField(
                label: "password".tr,
                hintText: "••••••••",
                controller: signUpController.accountPasswordController,
                focusNode: _passwordFocus,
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
              const SizedBox(height: 16),

              // Confirm Password
              AppAuthTextField(
                label: "confirm_password".tr,
                hintText: "••••••••",
                controller: signUpController.accountConfirmPasswordController,
                focusNode: _confirmPasswordFocus,
                inputType: TextInputType.visiblePassword,
                inputAction: TextInputAction.done,
                isPassword: true,
                prefixIcon: Icons.lock_outline_rounded,
                isRequired: true,
                validator: (value) {
                  return (value == null || value.isEmpty)
                      ? "field_cannot_be_empty".tr
                      : value != signUpController.accountPasswordController.text
                          ? "confirm_password_does_not_matched".tr
                          : null;
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
