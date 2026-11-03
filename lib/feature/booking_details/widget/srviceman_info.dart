import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

/// Task 5 – Premium serviceman information card.
/// Consistent design with BookingDetailsCustomerInfo.
class BookingDetailsServicemanInfo extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  const BookingDetailsServicemanInfo({super.key, required this.bookingDetails});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color primary = Theme.of(context).primaryColor;

    return GetBuilder<BookingDetailsController>(
      builder: (ctrl) {
        return Container(
          margin: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeDefault,
            vertical: Dimensions.paddingSizeSmall,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black.withValues(alpha: 0.18) : const Color(0x0A000000),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Section header ─────────────────────────────────────────
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: primary.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.engineering_rounded, size: 14, color: primary),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'serviceman_info'.trTitle,
                            style: robotoBold.copyWith(
                              fontSize: 14,
                              color: primary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Edit / re-assign button (only on accepted/ongoing)
                    if (bookingDetails.bookingStatus == 'accepted' ||
                        bookingDetails.bookingStatus == 'ongoing')
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          Get.find<ServicemanSetupController>().fromBookingDetailsPage(true);
                          ctrl.showHideExpandView(350);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: primary.withValues(alpha: 0.2),
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.edit_rounded, size: 13, color: primary),
                              const SizedBox(width: 4),
                              Text(
                                'edit'.trTitle,
                                style: robotoMedium.copyWith(
                                  fontSize: 11,
                                  color: primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 14),
                Divider(
                  height: 1,
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : const Color(0xFFF1F5F9),
                ),
                const SizedBox(height: 14),

                // ── Serviceman card or placeholder ─────────────────────────
                bookingDetails.serviceman != null
                    ? BottomCard(
                        name:
                            '${bookingDetails.serviceman!.user!.firstName!} ${bookingDetails.serviceman!.user!.lastName!}',
                        phone: bookingDetails.serviceman!.user!.phone!,
                        image: bookingDetails.serviceman?.user?.profileImageFullPath ?? '',
                        onCall: (bookingDetails.serviceman?.user?.phone?.isNotEmpty ?? false)
                            ? () => launchUrl(
                                  Uri(
                                    scheme: 'tel',
                                    path: bookingDetails.serviceman!.user!.phone!,
                                  ),
                                  mode: LaunchMode.externalApplication,
                                )
                            : null,
                      )
                    : _buildMissingServicemanPlaceholder(context, isDark),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMissingServicemanPlaceholder(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.02),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.05),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person_off_rounded,
            size: 32,
            color: Theme.of(context).hintColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          Text(
            'missing_serviceman_information'.tr,
            style: robotoMedium.copyWith(
              fontSize: 13,
              color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'this_serviceman_may_deleted'.tr,
            style: robotoRegular.copyWith(
              fontSize: 11,
              color: Theme.of(context).hintColor.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
