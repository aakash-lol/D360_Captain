import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_step_progress_header.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int _currentStep = 1;
  final int _totalSteps = 4;

  final GlobalKey<FormState> step1FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step2FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step3FormKey = GlobalKey<FormState>();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadData();
    Get.find<LocationController>().setPickedLocation(shouldUpdate: false);
    Get.find<SignUpController>().checkOthersFieldValidity(
      shouldUpdate: false,
      isInitial: true,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoSelectBusinessPlan();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _loadData() {
    Get.find<SplashController>().getConfigData();
    Get.find<BusinessSubscriptionController>().getSubscriptionPackageList();
  }

  void _autoSelectBusinessPlan() {
    var config = Get.find<SplashController>().configModel.content;
    bool hasCommission = config?.commissionBasePlan == 1;
    bool hasSubscription = config?.subscriptionBasePlan == 1;
    var signUpController = Get.find<SignUpController>();

    if (hasCommission && !hasSubscription) {
      signUpController.updateBusinessPlanType(
        BusinessPlanType.commissionBase,
        shouldUpdate: false,
      );
    } else if (!hasCommission && hasSubscription) {
      signUpController.updateBusinessPlanType(
        BusinessPlanType.subscriptionBase,
        shouldUpdate: false,
      );
    }
    signUpController.update();
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 1:
        return 'basic_information'.trTitle;
      case 2:
        return 'business_information'.trTitle;
      case 3:
        return 'location_information'.trTitle;
      case 4:
        return 'choose_business_plan'.trTitle;
      default:
        return '';
    }
  }
String _getStepSubtitle(int step) {
  switch (step) {
    case 1:
      return 'Enter your account and company credentials';
    case 2:
      return 'Provide contact and identity verification';
    case 3:
      return 'Set your operating address and map location';
    case 4:
      return 'Select the best plan for your business';
    default:
      return '';
  }
}
  // String _getStepSubtitle(int step) {
  //   switch (step) {
  //     case 1:
  //       return 'enter_your_account_and_company_credentials'.tr;
  //     case 2:
  //       return 'provide_contact_and_identity_verification'.tr;
  //     case 3:
  //       return 'set_your_operating_address_and_map_location'.tr;
  //     case 4:
  //       return 'select_the_best_plan_for_your_business'.tr;
  //     default:
  //       return '';
  //   }
  // }

  void _goToNextStep(SignUpController signUpController, dynamic config) {
    if (_currentStep == 1) {
      bool step1Valid = step1FormKey.currentState!.validate();
      if (!step1Valid) return;
      setState(() => _currentStep = 2);
      _scrollToTop();
    } else if (_currentStep == 2) {
      bool step2Valid = step2FormKey.currentState!.validate();
      signUpController.checkOthersFieldValidity(step2: true);

      if (!step2Valid ||
          !signUpController.isZoneValid ||
          !signUpController.isIdentityTypeValid ||
          !signUpController.isIdentityImageValid) {
        return;
      }
      setState(() => _currentStep = 3);
      _scrollToTop();
    } else if (_currentStep == 3) {
      bool step3Valid = step3FormKey.currentState!.validate();
      if (!step3Valid) return;
      setState(() => _currentStep = 4);
      _scrollToTop();
    } else if (_currentStep == 4) {
      _validateAndRegister(signUpController, config);
    }
  }

  void _goToPreviousStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
      _scrollToTop();
    } else {
      Get.back();
    }
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  void _validateAndRegister(SignUpController signUpController, dynamic config) {
    debugPrint('');
    debugPrint('==========================================');
    debugPrint('       REGISTER BUTTON PRESSED');
    debugPrint('==========================================');

    debugPrint('Business plan: ${signUpController.selectedBusinessPlan}');

    debugPrint(
      'Subscription package: '
      '${signUpController.selectedSubscriptionPackage?.id}',
    );

    debugPrint(
      'Subscription payment type: '
      '${signUpController.selectedSubscriptionPaymentType}',
    );

    debugPrint(
      'Digital payment index: '
      '${signUpController.selectedDigitalPaymentMethodIndex}',
    );

    debugPrint(
      'Profile image: '
      '${signUpController.profileImageFile?.path}',
    );

    debugPrint(
      'Cover image: '
      '${signUpController.coverImageFile?.path}',
    );

    debugPrint(
      'Identity images: '
      '${signUpController.selectedIdentityImageList.length}',
    );

    debugPrint('==========================================');

    if (signUpController.selectedBusinessPlan == null) {
      debugPrint('REGISTER STOPPED: Business plan is NULL');

      showCustomSnackBar(
        "choose_business_plan".tr,
        type: ToasterMessageType.info,
      );
      return;
    }

    if (signUpController.selectedBusinessPlan ==
        BusinessPlanType.commissionBase) {
      debugPrint('PLAN = COMMISSION BASE');
      debugPrint('CALLING registration()');

      signUpController.registration(_getSignUpBody(signUpController));

      return;
    }

    debugPrint('PLAN = SUBSCRIPTION BASE');

    if (signUpController.selectedSubscriptionPackage == null) {
      debugPrint('REGISTER STOPPED: Subscription package is NULL');

      showCustomSnackBar(
        "no_subscription_plan_available_at_this_moment".tr,
        type: ToasterMessageType.info,
      );
      return;
    }

    if (signUpController.selectedSubscriptionPaymentType == null) {
      debugPrint('REGISTER STOPPED: Payment type is NULL');

      showCustomSnackBar(
        "free_trail_hint_text".tr,
        type: ToasterMessageType.info,
      );
      return;
    }

    if (signUpController.selectedSubscriptionPaymentType ==
            SubscriptionPaymentType.digital &&
        signUpController.selectedDigitalPaymentMethodIndex == -1) {
      debugPrint('REGISTER STOPPED: Digital payment method is -1');

      showCustomSnackBar(
        "select_payment_method".tr,
        type: ToasterMessageType.info,
      );
      return;
    }

    debugPrint('ALL REGISTRATION VALIDATION PASSED');
    debugPrint('CALLING registration()');

    signUpController.registration(_getSignUpBody(signUpController));
  }
  // void _validateAndRegister(SignUpController signUpController, dynamic config) {
  //   if (signUpController.selectedBusinessPlan == null) {
  //     showCustomSnackBar("choose_business_plan".tr, type: ToasterMessageType.info);
  //     return;
  //   }

  //   if (signUpController.selectedBusinessPlan == BusinessPlanType.commissionBase) {
  //     signUpController.registration(_getSignUpBody(signUpController));
  //     return;
  //   }

  //   if (signUpController.selectedSubscriptionPackage == null) {
  //     showCustomSnackBar("no_subscription_plan_available_at_this_moment".tr, type: ToasterMessageType.info);
  //     return;
  //   }

  //   if (signUpController.selectedSubscriptionPaymentType == null) {
  //     showCustomSnackBar("free_trail_hint_text".tr, type: ToasterMessageType.info);
  //     return;
  //   }

  //   if (signUpController.selectedSubscriptionPaymentType == SubscriptionPaymentType.digital &&
  //       signUpController.selectedDigitalPaymentMethodIndex == -1) {
  //     showCustomSnackBar("select_payment_method".tr, type: ToasterMessageType.info);
  //     return;
  //   }

  //   signUpController.registration(_getSignUpBody(signUpController));
  // }

  SignUpBody _getSignUpBody(SignUpController signUpController) {
    String companyNumberWithCountryCode =
        signUpController.countryDialCode +
        ValidationHelper.getValidPhone(
          "${signUpController.countryDialCode}${signUpController.companyPhoneController.value.text}",
        );

    String contactNumberWithCountryCode =
        signUpController.countryDialCode +
        ValidationHelper.getValidPhone(
          "${signUpController.countryDialCode}${signUpController.contactPersonPhoneController.value.text}",
        );

    DigitalPaymentMethod? paymentMethod;

    if (signUpController.selectedDigitalPaymentMethodIndex != -1 &&
        signUpController.selectedBusinessPlan ==
            BusinessPlanType.subscriptionBase) {
      List<DigitalPaymentMethod> paymentMethodList =
          Get.find<SplashController>().configModel.content?.paymentMethodList ??
          [];
      paymentMethod =
          paymentMethodList[signUpController.selectedDigitalPaymentMethodIndex];
    }

    SignUpBody signUpBody = SignUpBody(
      contactPersonEmail: signUpController.contactPersonEmailController.text,
      contactPersonName: signUpController.contactPersonNameController.text,
      contactPersonPhone: contactNumberWithCountryCode,
      password: signUpController.accountPasswordController.text,
      confirmedPassword: signUpController.accountConfirmPasswordController.text,
      companyName: signUpController.companyNameController.text,
      companyAddress: signUpController.companyAddressController.text,
      companyEmail: signUpController.companyEmailController.text,
      companyPhone: companyNumberWithCountryCode,
      accountEmail: signUpController.companyEmailController.text,
      accountPhone: companyNumberWithCountryCode,
      identityType: AppConstants.identityTypeList.firstWhere(
        (type) =>
            type == signUpController.selectedIdentityType ||
            type.tr.toLowerCase() ==
                signUpController.selectedIdentityType.toLowerCase(),
        orElse: () => signUpController.selectedIdentityType,
      ),
      identityNumber: signUpController.identityNumberController.text,
      zoneId: signUpController.selectedZoneId,
      lat: "${Get.find<LocationController>().pickPosition.latitude}",
      lon: "${Get.find<LocationController>().pickPosition.longitude}",
      chooseBusinessPlan:
          signUpController.selectedBusinessPlan ==
              BusinessPlanType.commissionBase
          ? "commission_base"
          : "subscription_base",
      subscriptionPackageId: signUpController.selectedSubscriptionPackage?.id,
      paymentMethod: paymentMethod?.gateway,
      freeTrialOrPayment:
          signUpController.selectedSubscriptionPaymentType ==
              SubscriptionPaymentType.freeTrail
          ? "free_trial"
          : "payment",
      paymentPlatform: "app",
    );
    return signUpBody;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? D360Colors.blackBase
          : D360Colors.backgroundGray,
      body: SafeArea(
        child: GetBuilder<SplashController>(
          builder: (splashController) {
            var config = splashController.configModel.content;
            return GetBuilder<SignUpController>(
              builder: (signUpController) {
                return Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Column(
                      children: [
                        // Step Header Bar
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                          child: AppStepProgressHeader(
                            currentStep: _currentStep,
                            totalSteps: _totalSteps,
                            title: _getStepTitle(_currentStep),
                            subtitle: _getStepSubtitle(_currentStep),
                            onBackPressed: _goToPreviousStep,
                          ),
                        ),

                        // Form Step Body Card
                        Expanded(
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? D360Colors.darkCard
                                    : D360Colors.cardWhite,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: D360Colors.cardBorder,
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                child: _buildStepContent(signUpController),
                              ),
                            ),
                          ),
                        ),

                        // Bottom Navigation Action Bar
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? D360Colors.darkCard
                                : D360Colors.cardWhite,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: const Offset(0, -4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              if (_currentStep > 1) ...[
                                Expanded(
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      side: const BorderSide(
                                        color: D360Colors.cardBorder,
                                      ),
                                    ),
                                    onPressed: _goToPreviousStep,
                                    child: Text(
                                      'back'.tr,
                                      style: robotoMedium.copyWith(
                                        fontSize: 15,
                                        color: isDark
                                            ? Colors.white
                                            : D360Colors.textPrimaryLight,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ],
                              Expanded(
                                flex: 2,
                                child: CustomButton(
                                  btnTxt: _currentStep < _totalSteps
                                      ? 'continue'.tr
                                      : 'register'.tr,
                                  isLoading:
                                      signUpController.isLoading,
                                  onPressed:
                                      (_currentStep == 4 &&
                                          signUpController
                                                  .selectedBusinessPlan ==
                                              BusinessPlanType
                                                  .subscriptionBase &&
                                          config?.digitalPayment == 0 &&
                                          config?.subscriptionFreeTrail == 0)
                                      ? null
                                      : () => _goToNextStep(
                                          signUpController,
                                          config,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildStepContent(SignUpController signUpController) {
    switch (_currentStep) {
      case 1:
        return SignUpStep1(key: const ValueKey(1), formKey: step1FormKey);
      case 2:
        return SignUpStep2(key: const ValueKey(2), formKey: step2FormKey);
      case 3:
        return SignUpStep3(key: const ValueKey(3), formKey: step3FormKey);
      case 4:
        return Column(
          key: const ValueKey(4),
          children: [
            const SignUpStep4(),
            if (signUpController.selectedBusinessPlan ==
                BusinessPlanType.subscriptionBase)
              const SignUpStep5(),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
