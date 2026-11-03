import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/auth/widgets/app_choice_card.dart';

class SignUpStep4 extends StatefulWidget {
  const SignUpStep4({super.key});

  @override
  State<SignUpStep4> createState() => _SignUpStep4State();
}

class _SignUpStep4State extends State<SignUpStep4> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<BusinessSubscriptionController>(
      builder: (subscriptionController) {
        final packages = subscriptionController
                .packageSubscriptionModel
                ?.subscriptionPackages
                ?.where((package) => package.id != "0")
                .toList() ??
            [];

        return GetBuilder<SplashController>(
          builder: (splashController) {
            return GetBuilder<SignUpController>(
              builder: (signUpController) {
                final config = splashController.configModel.content;

                final bool hasCommission =
                    config?.commissionBasePlan == 1;

                final bool hasSubscription =
                    config?.subscriptionBasePlan == 1;

                if (packages.isNotEmpty &&
                    signUpController.selectedSubscriptionPackage == null) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;

                    if (signUpController.selectedSubscriptionPackage == null) {
                      signUpController.updateSelectedSubscription(
                        packages.first,
                      );
                    }
                  });
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "choose_business_plan".trTitle,
                      style: robotoBold.copyWith(
                        fontSize: 18,
                        color: isDark
                            ? Colors.white
                            : D360Colors.textPrimaryLight,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "business_plan_hint_text".tr,
                      style: robotoRegular.copyWith(
                        fontSize: 14,
                        color: isDark
                            ? D360Colors.mediumGray
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (hasCommission || !hasSubscription) ...[
                      AppChoiceCard(
                        title: "commission_base".tr,
                        subtitle:
                            "${'with_this_you_pay'.tr} "
                            "${config?.defaultCommission ?? ""}% "
                            "${"commission_on_every_service_you_provide".tr}",
                        icon: Icons.percent_rounded,
                        isSelected:
                            signUpController.selectedBusinessPlan ==
                                BusinessPlanType.commissionBase,
                        onTap: () {
                          signUpController.updateBusinessPlanType(
                            BusinessPlanType.commissionBase,
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],

                    if (hasSubscription) ...[
                      AppChoiceCard(
                        title: "subscription_base".tr,
                        subtitle:
                            "just_select_plan_and_pay_subscription_fee_and_business_with_us"
                                .tr,
                        badgeText: "Recommended",
                        icon: Icons.workspace_premium_rounded,
                        isSelected:
                            signUpController.selectedBusinessPlan ==
                                BusinessPlanType.subscriptionBase,
                        onTap: () {
                          signUpController.updateBusinessPlanType(
                            BusinessPlanType.subscriptionBase,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                    ],

                    if (hasSubscription &&
                        signUpController.selectedBusinessPlan ==
                            BusinessPlanType.subscriptionBase) ...[
                      Text(
                        "select_subscription_package".trTitle,
                        style: robotoBold.copyWith(
                          fontSize: 16,
                          color: isDark
                              ? Colors.white
                              : D360Colors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 12),

                      if (packages.isNotEmpty)
                        Column(
                          children: packages.map((package) {
                            final bool isPackageSelected =
                                signUpController
                                        .selectedSubscriptionPackage?.id ==
                                    package.id;

                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 10),
                              child: InkWell(
                                onTap: () {
                                  signUpController
                                      .updateSelectedSubscription(package);
                                },
                                borderRadius:
                                    BorderRadius.circular(12),
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 180),
                                  padding:
                                      const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: isPackageSelected
                                        ? (isDark
                                            ? D360Colors.blue900
                                                .withValues(alpha: 0.3)
                                            : D360Colors.blue50)
                                        : (isDark
                                            ? D360Colors
                                                .darkSurfaceVariant
                                            : D360Colors.cardWhite),
                                    borderRadius:
                                        BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isPackageSelected
                                          ? D360Colors.blue600
                                          : D360Colors.cardBorder,
                                      width:
                                          isPackageSelected ? 2.0 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              package.name ?? '',
                                              style:
                                                  robotoBold.copyWith(
                                                fontSize: 16,
                                                color: isDark
                                                    ? Colors.white
                                                    : D360Colors
                                                        .textPrimaryLight,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${PriceConverter.convertPrice(package.price)} / ${package.duration} ${'days'.tr}',
                                              style:
                                                  robotoBold.copyWith(
                                                fontSize: 14,
                                                color:
                                                    D360Colors.blue600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: 22,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isPackageSelected
                                                ? D360Colors.blue600
                                                : D360Colors.mediumGray,
                                            width: isPackageSelected
                                                ? 6.5
                                                : 1.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        )
                      else
                        Column(
                          children: [
                            const SizedBox(height: 10),
                            if (subscriptionController.isLoading)
                              const CircularProgressIndicator()
                            else
                              Text(
                                "no_subscription_plan_available_at_this_moment"
                                    .tr,
                                style: robotoRegular.copyWith(
                                  color: isDark
                                      ? Colors.white70
                                      : D360Colors.textSecondaryLight,
                                ),
                              ),
                          ],
                        ),
                    ],
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}