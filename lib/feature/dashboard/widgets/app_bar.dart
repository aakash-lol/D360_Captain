import 'package:d360captain/helper/help_me.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:flutter/material.dart';

/// UC-style shared AppBar used on Booking Requests and other top-level screens.
class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color color;
  final bool fromBookingRequest;
  final double? titleFontSize;

  const MainAppBar({
    super.key,
    this.title,
    required this.color,
    this.fromBookingRequest = false,
    this.titleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;

    final Color backgroundColor =
        isDark ? D360Colors.blackBase : Colors.white;

    final Color iconColor =
        isDark ? Colors.white : D360Colors.ucBlack;

    return GetBuilder<NotificationController>(
      builder: (notificationController) {
        return GetBuilder<SplashController>(
          builder: (splashController) {
            final List<String> bookingFilterList = [
              'all_booking',
              'regular_booking',
              'repeat_booking',
            ];

            return AppBar(
              elevation: 0,
              titleSpacing: 14,
              surfaceTintColor: Colors.transparent,
              backgroundColor: backgroundColor,
              shadowColor: Colors.transparent,

              // ------------------------------------------------------------
              // Bottom divider
              // ------------------------------------------------------------
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1),
                child: Container(
                  height: 1,
                  color: isDark
                      ? D360Colors.dividerDark
                      : D360Colors.dividerLight,
                ),
              ),

              // ------------------------------------------------------------
              // Captain Logo
              // ------------------------------------------------------------
              leading: Padding(
                padding: const EdgeInsets.only(
                  left: 12,
                  top: 8,
                  bottom: 8,
                ),
                child: Center(
                  child: Container(
                    width: 40,
                    height: 40,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF151B28)
                          : const Color(0xFFF5F7FA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.10)
                            : const Color(0xFFE5EAF1),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.18 : 0.06,
                          ),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/captainlogoo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),

              leadingWidth: 56,

              // ------------------------------------------------------------
              // Title
              // ------------------------------------------------------------
              title: title != null
                  ? Text(
                      title!.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: robotoBold.copyWith(
                        color: isDark
                            ? D360Colors.textPrimaryDark
                            : D360Colors.textPrimaryLight,
                        fontSize: titleFontSize ?? 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    )
                  : Image.asset(
                      Images.logo,
                      width: 90,
                      fit: BoxFit.contain,
                    ),

              // ------------------------------------------------------------
              // Actions
              // ------------------------------------------------------------
              actions: [
                // Booking Request filter
                if (fromBookingRequest &&
                    Get.find<SplashController>()
                            .configModel
                            .content
                            ?.biddingStatus ==
                        1) ...[
                  GetBuilder<BookingRequestController>(
                    builder: (bookingRequestController) {
                      return PopupMenuButton<String>(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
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
                        padding: EdgeInsets.zero,
                        menuPadding: EdgeInsets.zero,

                        itemBuilder: (BuildContext context) {
                          return bookingFilterList.map((String option) {
                            final ServiceType type =
                                option == 'regular_booking'
                                    ? ServiceType.regular
                                    : option == 'repeat_booking'
                                        ? ServiceType.repeat
                                        : ServiceType.all;

                            final bool isSelected =
                                bookingRequestController
                                        .selectedServiceType ==
                                    type;

                            return PopupMenuItem<String>(
                              value: option,
                              padding: EdgeInsets.zero,
                              height: 45,
                              child: isSelected
                                  ? Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(4),
                                        color: isDark
                                            ? D360Colors
                                                .darkSurfaceVariant
                                            : D360Colors.surfaceElevated,
                                      ),
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal:
                                            Dimensions.paddingSizeDefault,
                                        vertical: 12,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            option.tr,
                                            style: robotoBold.copyWith(
                                              color: isDark
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                          const Icon(
                                            Icons.check_rounded,
                                            size: 16,
                                          ),
                                        ],
                                      ),
                                    )
                                  : Padding(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal:
                                            Dimensions.paddingSizeDefault,
                                      ),
                                      child: Text(
                                        option.tr,
                                        style: robotoRegular,
                                      ),
                                    ),
                              onTap: () {
                                bookingRequestController
                                    .updateSelectedServiceType(
                                  type: option == 'regular_booking'
                                      ? ServiceType.regular
                                      : option == 'repeat_booking'
                                          ? ServiceType.repeat
                                          : ServiceType.all,
                                );
                              },
                            );
                          }).toList();
                        },

                        child: Stack(
                          alignment: AlignmentDirectional.center,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              child: Icon(
                                Icons.filter_list_rounded,
                                size: 22,
                                color: iconColor,
                              ),
                            ),

                            if (bookingRequestController
                                    .selectedServiceType !=
                                ServiceType.all)
                              const Positioned(
                                right: 6,
                                top: 6,
                                child: Icon(
                                  Icons.circle,
                                  size: 8,
                                  color: D360Colors.error,
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ]

                // Normal AppBar actions
                else ...[
                  // Chat
                  IconButton(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4),
                    onPressed: () {
                      if (isRedundentClick(DateTime.now())) return;

                      Get.toNamed(
                        RouteHelper.getInboxScreenRoute(),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/actions/chat.svg',
                      width: 22,
                      height: 22,
                      color: iconColor,
                    ),
                  ),

                  // Notifications
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IconButton(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 4),
                        onPressed: () {
                          if (isRedundentClick(DateTime.now())) return;

                          Get.toNamed(
                            RouteHelper.getNotificationRoute(),
                          );

                          notificationController
                              .resetNotificationCount();
                        },
                        icon: SvgPicture.asset(
                          'assets/icons/actions/notification.svg',
                          width: 22,
                          height: 22,
                          color: iconColor,
                        ),
                      ),

                      if (notificationController
                              .unseenNotificationCount >
                          0)
                        Positioned(
                          right: 5,
                          top: 5,
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 3,
                            ),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: D360Colors.error,
                            ),
                            child: Center(
                              child: Text(
                                notificationController
                                    .unseenNotificationCount
                                    .toString(),
                                style: robotoBold.copyWith(
                                  color: Colors.white,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 8),
                ],
              ],
            );
          },
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size(
        double.maxFinite,
        57,
      );
}