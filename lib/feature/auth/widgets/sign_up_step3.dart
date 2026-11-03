import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_auth_text_field.dart';

class SignUpStep3 extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const SignUpStep3({super.key, required this.formKey});

  @override
  State<SignUpStep3> createState() => _SignUpStep3State();
}

class _SignUpStep3State extends State<SignUpStep3> {
  final FocusNode _addressFocus = FocusNode();

  @override
  void dispose() {
    _addressFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<SignUpController>(
      builder: (signUpController) {
        return Form(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "location_information".trTitle,
                style: robotoBold.copyWith(
                  fontSize: 16,
                  color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 12),

              // Address Field
              AppAuthTextField(
                label: "address".tr,
                hintText: "enter_company_address".tr,
                controller: signUpController.companyAddressController,
                focusNode: _addressFocus,
                maxLines: 3,
                prefixIcon: Icons.location_on_outlined,
                isRequired: true,
                validator: (value) {
                  return (value == null || value.trim().isEmpty)
                      ? "fill_required_field".tr
                      : null;
                },
              ),
              const SizedBox(height: 20),

              // Interactive Location Picker Tile
              GetBuilder<LocationController>(
                builder: (locationController) {
                  final String currentAddress = locationController.pickAddress.address ?? '';
                  final bool hasLocation = currentAddress.isNotEmpty;

                  return InkWell(
                    onTap: () {
                      locationController.getCurrentLocation(true);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? D360Colors.darkSurfaceVariant : D360Colors.blue50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: hasLocation
                              ? D360Colors.blue600
                              : D360Colors.cardBorder,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: const BoxDecoration(
                              color: D360Colors.blue600,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.my_location_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hasLocation
                                      ? currentAddress
                                      : 'set_your_location_on_map'.tr,
                                  style: robotoBold.copyWith(
                                    fontSize: 14,
                                    color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'tap_to_select_exact_map_location'.tr,
                                  style: robotoRegular.copyWith(
                                    fontSize: 12,
                                    color: isDark
                                        ? D360Colors.mediumGray
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: isDark ? D360Colors.mediumGray : D360Colors.darkGray,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}