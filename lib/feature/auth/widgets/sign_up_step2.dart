
import 'dart:io';

import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';
import 'package:d360captain/feature/auth/widgets/app_choice_card.dart';

class SignUpStep2 extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  const SignUpStep2({
    super.key,
    required this.formKey,
  });

  @override
  State<SignUpStep2> createState() => _SignUpStep2State();
}

class _SignUpStep2State extends State<SignUpStep2> {
  final FocusNode _identityNumberFocus = FocusNode();

  @override
  void dispose() {
    _identityNumberFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<SignUpController>(
      builder: (signUpController) {
        return Form(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company Logo (Optional)
              // Company Logo (Required)
Text.rich(
  TextSpan(
    children: [
      TextSpan(
        text: "Your Image",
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

              Text(
                "Upload your image",
                style: robotoRegular.copyWith(
                  fontSize: 12,
                  color: isDark
                      ? D360Colors.mediumGray
                      : D360Colors.textSecondaryLight,
                ),
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  signUpController.pickCompanyLogo();
                },
                child: Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    color: isDark
                        ? D360Colors.darkSurfaceVariant
                        : D360Colors.cardWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: D360Colors.cardBorder,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: signUpController.profileImageFile != null
                        ? Image.file(
                            File(
                              signUpController.profileImageFile!.path,
                            ),
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.contain,
                          )
                        : Image.asset(
                            'assets/images/default_company_logo.png',
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.business_rounded,
                                      size: 42,
                                      color: isDark
                                          ? D360Colors.mediumGray
                                          : D360Colors.darkGray,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "Tap to upload logo (optional)",
                                      style: robotoMedium.copyWith(
                                        fontSize: 14,
                                        color: isDark
                                            ? Colors.white
                                            : D360Colors.textPrimaryLight,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ),

              if (signUpController.profileImageFile != null) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {
                      signUpController.removeCompanyLogo();
                    },
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                    ),
                    label: Text(
                      "Remove",
                      style: robotoMedium.copyWith(
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // Operating Zone
              Text(
                "select_zone".trTitle,
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: isDark
                      ? Colors.white
                      : D360Colors.textPrimaryLight,
                ),
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? D360Colors.darkSurfaceVariant
                      : D360Colors.cardWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: signUpController.isZoneValid
                        ? D360Colors.cardBorder
                        : Theme.of(context).colorScheme.error,
                    width: 1,
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<ZoneData>(
                    isExpanded: true,
                    dropdownColor: isDark
                        ? D360Colors.darkCard
                        : D360Colors.cardWhite,
                    hint: Text(
                      signUpController.selectedZoneName == ""
                          ? "select_your_zone".tr
                          : signUpController.selectedZoneName,
                      style: robotoRegular.copyWith(
                        fontSize: 14,
                        color: signUpController.selectedZoneName == ""
                            ? D360Colors.mediumGray
                            : (isDark
                                ? Colors.white
                                : D360Colors.textPrimaryLight),
                      ),
                    ),
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: isDark
                          ? D360Colors.mediumGray
                          : D360Colors.darkGray,
                    ),
                    items: signUpController.zoneList.map((ZoneData zoneData) {
                      return DropdownMenuItem<ZoneData>(
                        value: zoneData,
                        child: Text(
                          zoneData.name ?? "",
                          style: robotoRegular.copyWith(
                            fontSize: 14,
                            color: isDark
                                ? Colors.white
                                : D360Colors.textPrimaryLight,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (ZoneData? zoneData) {
                      if (zoneData != null) {
                        signUpController.setZoneData(
                          zoneData.name!,
                          zoneData.id!,
                        );

                        signUpController.checkOthersFieldValidity(
                          step2: true,
                        );
                      }
                    },
                  ),
                ),
              ),

              if (!signUpController.isZoneValid) ...[
                const SizedBox(height: 4),
                Text(
                  "fill_required_field".tr,
                  style: robotoRegular.copyWith(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // Identity Type
              Text(
                "identity_type".trTitle,
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: isDark
                      ? Colors.white
                      : D360Colors.textPrimaryLight,
                ),
              ),

              const SizedBox(height: 10),

              Column(
                children: AppConstants.identityTypeList.map((type) {
                  final bool isSelected =
                      signUpController.selectedIdentityType == type;

                  IconData cardIcon = Icons.badge_outlined;

                  if (type == "passport") {
                    cardIcon = Icons.card_travel_rounded;
                  }

                  if (type == "driving_license") {
                    cardIcon = Icons.time_to_leave_rounded;
                  }

                  if (type == "nid") {
                    cardIcon = Icons.badge_rounded;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: AppChoiceCard(
                      title: type.tr,
                      icon: cardIcon,
                      isSelected: isSelected,
                      onTap: () {
                        signUpController.setIdentityType(type);

                        signUpController.checkOthersFieldValidity(
                          step2: true,
                        );
                      },
                    ),
                  );
                }).toList(),
              ),

              if (!signUpController.isIdentityTypeValid) ...[
                const SizedBox(height: 4),
                Text(
                  "fill_required_field".tr,
                  style: robotoRegular.copyWith(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // Identity Number// Identity Number
AppAuthTextField(
  label: "identity_number".tr,
  hintText: "enter_identity_number".tr,
  controller: signUpController.identityNumberController,
  focusNode: _identityNumberFocus,
  inputType: TextInputType.text,
  prefixIcon: Icons.fingerprint_rounded,
  isRequired: true,
  validator: (value) {
    if (value == null || value.trim().isEmpty) {
      return "enter_identity_number".tr;
    }
    return null;
  },
),

const SizedBox(height: 24),
              // Identity Documents
              Text(
                "identity_image".trTitle,
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: isDark
                      ? Colors.white
                      : D360Colors.textPrimaryLight,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "identity_image_upload_hint".tr,
                style: robotoRegular.copyWith(
                  fontSize: 12,
                  color: isDark
                      ? D360Colors.mediumGray
                      : D360Colors.textSecondaryLight,
                ),
              ),

              const SizedBox(height: 8),

              if (signUpController.selectedIdentityImageList.isNotEmpty)
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount:
                      signUpController.selectedIdentityImageList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              File(
                                signUpController
                                    .selectedIdentityImageList[index]
                                    .file
                                    .path,
                              ),
                              fit: BoxFit.cover,
                              height: 110,
                              width: double.infinity,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.black.withValues(
                                alpha: 0.6,
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.close_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                onPressed: () {
                                  signUpController.pickIdentityImage(
                                    true,
                                    index: index,
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

              if (signUpController.selectedIdentityImageList.length <
                  AppConstants.limitOfPickedIdentityImageNumber) ...[
                const SizedBox(height: 6),

                DottedBorderBox(
                  height: 100,
                  width: double.infinity,
                  showErrorBorder: !signUpController.isIdentityImageValid,
                  onTap: () {
                    signUpController.pickIdentityImage(false);
                  },
                ),

                if (!signUpController.isIdentityImageValid) ...[
                  const SizedBox(height: 4),
                  Text(
                    "provide_identity_image".tr,
                    style: robotoRegular.copyWith(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }
}
