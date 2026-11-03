import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

/// Tasks 1–4: When booking is marked "completed":
///   - Camera/image-upload sheet is NO LONGER shown.
///   - If bookingOtpVerification == 1 → CompletionCodeBottomSheet opens directly.
///   - If bookingOtpVerification == 0 → changeBookingStatus is called directly.
/// All other status transitions are unchanged.
class ChangeStatusDropdownButton extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  final String bookingId;
  final bool isSubBooking;
  const ChangeStatusDropdownButton({
    super.key,
    required this.bookingDetails,
    required this.bookingId,
    required this.isSubBooking,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingDetailsController>(builder: (bookingDetailsController) {
      List<String> statusList = List.from(bookingDetailsController.statusTypeList);
      if (isSubBooking && bookingDetails.isPaid == 1 && statusList.contains('canceled')) {
        statusList.remove('canceled');
      }

      final String dropdownStatus = isSubBooking
          ? bookingDetailsController.subBookingDropDownValue
          : bookingDetailsController.dropDownValue;

      final bool isDark = Get.isDarkMode;

      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeDefault,
          vertical: Dimensions.paddingSizeSmall + 4,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border(
            top: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.10) : const Color(0xFFF1F5F9),
              width: 0.8,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : Theme.of(context).primaryColor.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: bookingDetails.bookingStatus == 'pending'
            ? _buildPendingButtons(context, bookingDetailsController)
            : _buildStatusRow(context, bookingDetailsController, dropdownStatus, statusList),
      );
    });
  }

  // ─── Pending state: Accept / Ignore ─────────────────────────────────────────

  Widget _buildPendingButtons(
    BuildContext context,
    BookingDetailsController bookingDetailsController,
  ) {
    return Row(children: [
      Expanded(
        child: CustomButton(
          btnTxt: 'ignore'.trTitle,
          color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
          textColor: Theme.of(context).colorScheme.error,
          fontSize: Dimensions.fontSizeDefault,
          isLoading: false,
          onPressed: bookingDetailsController.isAcceptButtonLoading
              ? () {}
              : () {
                  showCustomDialog(
                    child: ConfirmationDialog(
                      yesButtonColor: Theme.of(Get.context!).primaryColor,
                      title: 'are_you_sure_to_ignore_the_booking_request'.tr,
                      description: 'once_you_ignore_the_request',
                      noButtonColor: Theme.of(context).colorScheme.error,
                      noTextColor: Colors.white,
                      icon: Images.warning,
                      noButtonText: 'cancel',
                      onYesPressed: () {
                        bookingDetailsController.ignoreBookingRequest(bookingId);
                        Get.back();
                        Get.back();
                      },
                    ),
                  );
                },
        ),
      ),
      const SizedBox(width: Dimensions.paddingSizeDefault),
      Expanded(
        child: CustomButton(
          btnTxt: 'accept'.trTitle,
          color: Theme.of(context).primaryColor,
          textColor: Colors.white,
          fontSize: Dimensions.fontSizeDefault,
          isLoading: bookingDetailsController.isAcceptButtonLoading,
          onPressed: bookingDetailsController.isIgnoreButtonLoading
              ? () {}
              : () {
                  if (Get.find<UserProfileController>()
                          .providerModel
                          ?.content
                          ?.subscriptionInfo
                          ?.subscribedPackageDetails
                          ?.isCanceled ==
                      1) {
                    showCustomSnackBar(
                        'your_subscription_plan_has_been_cancelled_you_will_not_able_to_accept_any_booking_request'
                            .tr,
                        type: ToasterMessageType.info);
                  } else {
                    Get.find<BusinessSubscriptionController>()
                        .openTrialEndBottomSheet()
                        .then((isTrial) {
                      if (isTrial) {
                        showCustomDialog(
                          child: ConfirmationDialog(
                            yesButtonColor: Theme.of(Get.context!).primaryColor,
                            title: 'want_accept_this_booking?'.tr,
                            icon: Images.servicemanImage,
                            description: 'accept_booking_hint_text'.tr,
                            onYesPressed: () {
                              bookingDetailsController.acceptBookingRequest(bookingId);
                              Get.back();
                            },
                            onNoPressed: () => Get.back(),
                          ),
                        );
                      }
                    });
                  }
                },
        ),
      ),
    ]);
  }

  // ─── Non-pending state: Status selector + Change button ─────────────────────

  Widget _buildStatusRow(
    BuildContext context,
    BookingDetailsController bookingDetailsController,
    String dropdownStatus,
    List<String> statusList,
  ) {
    final bool isDark = Get.isDarkMode;
    final Color primaryColor = Theme.of(context).primaryColor;

    return Row(children: [
      Expanded(
        child: PopupMenuButton<String>(
          onSelected: (String newValue) {
            bookingDetailsController.changeBookingStatusDropDownValue(newValue, isSubBooking);

            if (newValue == 'completed') {
              // Task 1: Reset photo evidence state — no image upload required.
              bookingDetailsController.changePhotoEvidenceStatus(status: false);
              // Do NOT open CameraButtonSheet. Completion Code dialog opens via "Change" button.
            }
          },
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width - 160,
          ),
          offset: const Offset(0, 250),
          elevation: 2,
          surfaceTintColor: Theme.of(context).cardColor,
          itemBuilder: (BuildContext context) {
            return statusList.map((String item) {
              final bool isSelected = dropdownStatus.tr.toLowerCase() == item;
              return PopupMenuItem<String>(
                value: item,
                padding: EdgeInsets.zero,
                child: isSelected
                    ? Container(
                        color: primaryColor.withValues(alpha: 0.08),
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeDefault,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.trTitle,
                              style: robotoMedium.copyWith(
                                color: primaryColor,
                              ),
                            ),
                            Icon(Icons.done, color: primaryColor),
                          ],
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeDefault,
                        ),
                        child: Text(item.trTitle),
                      ),
              );
            }).toList();
          },
          child: Container(
            height: 45,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.04) : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.12) : const Color(0xFFF1F5F9),
                width: 1.0,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSizeDefault,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dropdownStatus.trTitle,
                  style: robotoMedium.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),

      const SizedBox(width: Dimensions.paddingSizeDefault),

      // ── Modern Elevated Primary "Change" Button ─────────────────────────────
      Builder(builder: (context) {
        final bool canChange = !(bookingDetails.bookingStatus == 'completed' ||
            dropdownStatus == bookingDetails.bookingStatus ||
            bookingDetails.bookingStatus == 'canceled');

        if (bookingDetailsController.isStatusUpdateLoading) {
          return SizedBox(
            height: 45,
            width: 115,
            child: Center(
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: primaryColor,
                  strokeWidth: 2.5,
                ),
              ),
            ),
          );
        }

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: canChange
              ? () => _handleChangePressed(context, bookingDetailsController, dropdownStatus)
              : null,
          child: Container(
            height: 45,
            width: 115,
            decoration: BoxDecoration(
              color: canChange
                  ? primaryColor
                  : primaryColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: canChange
                    ? primaryColor
                    : primaryColor.withValues(alpha: 0.20),
                width: 0.8,
              ),
              boxShadow: canChange
                  ? [
                      BoxShadow(
                        color: primaryColor.withValues(alpha: 0.28),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                'change'.trTitle,
                style: robotoBold.copyWith(
                  fontSize: 13,
                  color: canChange ? Colors.white : primaryColor.withValues(alpha: 0.50),
                ),
              ),
            ),
          ),
        );
      }),
    ]);
  }

  // ─── Change button logic ─────────────────────────────────────────────────────

  void _handleChangePressed(
    BuildContext context,
    BookingDetailsController bookingDetailsController,
    String dropdownStatus,
  ) {
    if (dropdownStatus == 'completed') {
      // Task 1: Only Completion Code flow — no image upload.
      if (Get.find<SplashController>().configModel.content?.bookingOtpVerification == 1) {
        // Show Completion Code bottom sheet directly.
        showCustomBottomSheet(
          child: CompletionCodeBottomSheet(
            bookingId: bookingId,
            isSubBooking: isSubBooking,
          ),
        );
      } else {
        // No OTP required — mark completed directly.
        bookingDetailsController.changeBookingStatus(
          bookingId,
          bookingStatus: bookingDetails.bookingStatus,
          isSubBooking: isSubBooking,
        );
      }
    } else {
      bookingDetailsController.changeBookingStatus(
        bookingId,
        bookingStatus: bookingDetails.bookingStatus,
        isSubBooking: isSubBooking,
      );
    }
  }
}
