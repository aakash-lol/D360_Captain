import 'package:d360captain/common/widgets/uc_status_chip.dart';
import 'package:d360captain/helper/booking_helper.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/helper/extension_helper.dart';

class BookingRequestItem extends StatelessWidget {
  final BookingRequestModel booking;
  const BookingRequestItem({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final ongoingRepeatBooking =
        BookingHelper.getCurrentOngoingRepeatBooking(booking);

    final String subCategory = booking.subCategory?.name ?? '';
    final String readableId = booking.readableId ?? '';
    final String bookingDate = booking.createdAt != null
        ? DateConverter.dateMonthYearTime(
            DateConverter.isoUtcStringToLocalDate(booking.createdAt!))
        : '';

    final scheduledDate = BookingHelper.getRepeatBookingCurrentSchedule(booking);
    final String? scheduledDateStr = scheduledDate != null
        ? DateConverter.dateMonthYearTime(DateTime.tryParse(scheduledDate)!)
        : null;

    final double amount = booking.totalBookingAmount ?? 0;
    final String price = PriceConverter.convertPrice(amount);
    final String status = booking.bookingStatus ?? 'pending';
    final bool isRepeat = booking.isRepeatBooking == 1;
    final String locationLabel = booking.serviceLocation == 'provider'
        ? 'your_location'
        : 'customer_location';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          width: 1,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top Row: ID + Status ──────────────────────────────
                Row(
                  children: [
                    // Booking ID badge
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            '#$readableId',
                            style: robotoBold.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? D360Colors.textPrimaryDark
                                  : D360Colors.textPrimaryLight,
                            ),
                          ),
                          if (isRepeat) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: D360Colors.ongoingBg,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.repeat,
                                      size: 10,
                                      color: D360Colors.ongoingText),
                                  const SizedBox(width: 3),
                                  Text(
                                    'repeat'.trTitle,
                                    style: ucCaption.copyWith(
                                      fontSize: 10,
                                      color: D360Colors.ongoingText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    UcStatusChip(status: status),
                    const SizedBox(width: 28), // space for 3-dot menu
                  ],
                ),

                const SizedBox(height: 10),

                // ── Service Row ───────────────────────────────────────
                if (subCategory.isNotEmpty) ...[
                  Text(
                    subCategory,
                    style: robotoMedium.copyWith(
                      fontSize: 13,
                      color: isDark
                          ? D360Colors.textSecondaryDark
                          : D360Colors.textSecondaryLight,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                ],

                // ── Separator ─────────────────────────────────────────
                Divider(
                  height: 1,
                  color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
                ),
                const SizedBox(height: 10),

                // ── Dates + Price Row ─────────────────────────────────
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Booking date
                          if (bookingDate.isNotEmpty)
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: 12,
                                  color: isDark
                                      ? D360Colors.textSecondaryDark
                                      : D360Colors.textSecondaryLight,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${'booking_date'.trTitle}: ',
                                  style: ucLabelSm.copyWith(
                                    fontSize: 11,
                                    color: isDark
                                        ? D360Colors.textSecondaryDark
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    bookingDate,
                                    style: ucLabelSm.copyWith(
                                      fontSize: 11,
                                      color: isDark
                                          ? D360Colors.textPrimaryDark
                                          : D360Colors.textPrimaryLight,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textDirection: TextDirection.ltr,
                                  ),
                                ),
                              ],
                            ),

                          if (scheduledDateStr != null) ...[
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.schedule_rounded,
                                  size: 12,
                                  color: isDark
                                      ? D360Colors.textSecondaryDark
                                      : D360Colors.textSecondaryLight,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${'scheduled_date'.trTitle}: ',
                                  style: ucLabelSm.copyWith(
                                    fontSize: 11,
                                    color: isDark
                                        ? D360Colors.textSecondaryDark
                                        : D360Colors.textSecondaryLight,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    scheduledDateStr,
                                    style: ucLabelSm.copyWith(
                                      fontSize: 11,
                                      color: isDark
                                          ? D360Colors.textPrimaryDark
                                          : D360Colors.textPrimaryLight,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textDirection: TextDirection.ltr,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Price column
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'total_amount'.trTitle,
                          style: ucLabelSm.copyWith(
                            fontSize: 11,
                            color: isDark
                                ? D360Colors.textSecondaryDark
                                : D360Colors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          price,
                          style: robotoBold.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? D360Colors.textPrimaryDark
                                : D360Colors.textPrimaryLight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ── Location Chip ─────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isDark
                        ? D360Colors.darkSurfaceVariant
                        : D360Colors.surfaceElevated,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 14,
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.ucBlack,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        locationLabel.trTitle,
                        style: ucLabelSm.copyWith(
                          fontSize: 12,
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textPrimaryLight,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Full card tap target
          Positioned.fill(
            child: CustomInkWell(
              onTap: () {
                if (isRepeat) {
                  Get.toNamed(RouteHelper.getRepeatBookingDetailsRoute(
                      bookingId: booking.id!));
                } else {
                  Get.toNamed(RouteHelper.getBookingDetailsRoute(
                      bookingId: booking.id!));
                }
              },
            ),
          ),

          // 3-dot options menu (top-right)
          Positioned(
            right: 8,
            top: 10,
            child: GetBuilder<BookingRequestController>(
                builder: (bookingRequestController) {
              return PopupMenuButton<PopupMenuModel>(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: isDark
                        ? D360Colors.dividerDark
                        : D360Colors.dividerLight,
                  ),
                ),
                surfaceTintColor:
                    isDark ? D360Colors.darkCard : Colors.white,
                position: PopupMenuPosition.under,
                elevation: 8,
                shadowColor: Colors.black.withValues(alpha: 0.12),
                padding: EdgeInsets.zero,
                itemBuilder: (BuildContext context) {
                  return bookingRequestController
                      .getPopupMenuList(
                          status: booking.bookingStatus ?? '',
                          isRepeatBooking: isRepeat,
                          ongoingRepeatBooking: ongoingRepeatBooking)
                      .map((PopupMenuModel option) {
                    return PopupMenuItem<PopupMenuModel>(
                      onTap: () async {
                        if (option.title == 'booking_details' ||
                            option.title == 'full_booking_details') {
                          if (isRepeat) {
                            Get.toNamed(
                                RouteHelper.getRepeatBookingDetailsRoute(
                                    bookingId: booking.id!));
                          } else {
                            Get.toNamed(RouteHelper.getBookingDetailsRoute(
                                bookingId: booking.id));
                          }
                        } else if (option.title == 'accept') {
                          if (Get.find<UserProfileController>()
                                  .providerModel
                                  ?.content
                                  ?.subscriptionInfo
                                  ?.subscribedPackageDetails
                                  ?.isCanceled ==
                              1) {
                            showCustomSnackBar(
                                'your_subscription_plan_has_been_cancelled_you_will_not_able_to_accept_any_booking_request'
                                    .trTitle,
                                type: ToasterMessageType.info);
                          } else {
                            Get.find<BusinessSubscriptionController>()
                                .openTrialEndBottomSheet()
                                .then((isTrial) {
                              if (isTrial) {
                                showCustomDialog(
                                    child: ConfirmationDialog(
                                  noButtonColor: Theme.of(Get.context!)
                                      .colorScheme
                                      .error,
                                  noTextColor: Colors.white,
                                  yesButtonColor:
                                      Theme.of(Get.context!).primaryColor,
                                  title: 'want_accept_this_booking?'.trTitle,
                                  icon: Images.servicemanImage,
                                  description:
                                      'accept_booking_hint_text'.trTitle,
                                  onYesPressed: () {
                                    Get.find<BookingDetailsController>()
                                        .acceptBookingRequest(booking.id!);
                                    Get.back();
                                  },
                                  onNoPressed: () => Get.back(),
                                ));
                              }
                            });
                          }
                        } else if (option.title == 'ignore') {
                          showCustomDialog(
                              child: ConfirmationDialog(
                            yesButtonColor:
                                Theme.of(Get.context!).primaryColor,
                            title:
                                'are_you_sure_to_ignore_the_booking_request'
                                    .trTitle,
                            description:
                                'once_you_ignore_the_request'.trTitle,
                            noButtonColor:
                                Theme.of(context).colorScheme.error,
                            noTextColor: Colors.white,
                            icon: Images.warning,
                            noButtonText: 'cancel',
                            onYesPressed: () {
                              Get.find<BookingDetailsController>()
                                  .ignoreBookingRequest(booking.id!);
                              Get.back();
                              Get.back();
                            },
                          ));
                        } else if (option.title == 'download_invoice' ||
                            option.title == 'download_full_invoice') {
                          String languageCode =
                              Get.find<LocalizationController>()
                                  .locale
                                  .languageCode;
                          String uri =
                              '${AppConstants.baseUrl}${isRepeat ? AppConstants.fullRepeatBookingInvoiceUrl : AppConstants.regularBookingInvoiceUrl}${booking.id}/$languageCode';
                          await _launchUrl(Uri.parse(uri));
                        } else if (option.title ==
                                'download_ongoing_invoice' ||
                            option.title == 'download_upcoming_invoice') {
                          String languageCode =
                              Get.find<LocalizationController>()
                                  .locale
                                  .languageCode;
                          String uri =
                              '${AppConstants.baseUrl}${AppConstants.singleRepeatBookingInvoiceUrl}${ongoingRepeatBooking!.id}/$languageCode';
                          await _launchUrl(Uri.parse(uri));
                        } else if (option.title ==
                                'ongoing_booking_details' ||
                            option.title == 'upcoming_booking_details') {
                          Get.toNamed(RouteHelper.getBookingDetailsRoute(
                              subBookingId: ongoingRepeatBooking!.id!));
                        }
                      },
                      value: option,
                      height: 40,
                      child: Row(
                        children: [
                          const SizedBox(
                              width: Dimensions.paddingSizeExtraSmall),
                          Icon(option.icon,
                              size: 16,
                              color: isDark
                                  ? D360Colors.textSecondaryDark
                                  : D360Colors.textSecondaryLight),
                          const SizedBox(
                              width: Dimensions.paddingSizeSmall),
                          Text(
                            option.title.trTitle,
                            style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList();
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.more_vert_rounded,
                    color: isDark
                        ? D360Colors.textSecondaryDark
                        : D360Colors.textSecondaryLight,
                    size: 20,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
