import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/common/widgets/uc_shimmer.dart';
import 'package:d360captain/common/widgets/uc_avatar.dart';
import 'package:d360captain/common/widgets/uc_status_chip.dart';
import 'package:d360captain/feature/dashboard/widgets/earning_statistics_widget.dart';
import 'package:d360captain/feature/dashboard/widgets/advertisement_section.dart';
import 'package:d360captain/helper/extension_helper.dart';

class _HomeSubscriptionCard extends StatelessWidget {
  const _HomeSubscriptionCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            Get.toNamed(RouteHelper.getMySubscriptionRoute());
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFFE4E7EC),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF2FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    color: Color(0xFF1677FF),
                    size: 23,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Subscription',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF101828),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'View your plan and subscription details',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF667085),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF98A2B3),
                  size: 21,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  @override
  void initState() {
    super.initState();

    Get.find<DashboardController>().getDashboardData();
    Get.find<DashboardController>().getEarningData();
    Get.find<AdvertisementController>().getAdvertisementList('all', 1);
    Get.find<BusinessSettingController>().getBookingSettingsDataFromServer();
    Get.find<BusinessSettingController>()
        .getServiceAvailabilitySettingsFromServer();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: RefreshIndicator(
            color: D360Colors.brandBlue,
            backgroundColor: Colors.white,
            onRefresh: () async {
              HapticFeedback.lightImpact();

              await Get.find<DashboardController>().getDashboardData(
                reload: true,
              );

              await Get.find<AdvertisementController>().getAdvertisementList(
                'all',
                1,
                reload: true,
              );

              Get.find<DashboardController>().changeRecentActivityView(
                status: true,
                shouldUpdate: true,
              );

              Get.find<DashboardController>().changeTypeOfShowBookingStatus(
                status: true,
                shouldUpdate: true,
              );

              await Get.find<DashboardController>().getEarningData();

              await Get.find<UserProfileController>().getProviderInfo(
                reload: true,
              );

              Get.find<NotificationController>().getNotifications(
                1,
                saveNotificationCount: false,
              );

              Get.find<SplashController>().getConfigData();
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                const _CaptainHeader(),

                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SizedBox(height: 12),

                      // BRANDING
                      _BrandBanner(),

                      SizedBox(height: 12),

                      // ONLINE / OFFLINE
                      _AvailabilityStatusCard(),

                      // NEXT JOB
                      _NextJobActionCard(),

                      // QUICK ACTIONS
                      _QuickActions(),

const SizedBox(height: 14),

// MY SUBSCRIPTION
_HomeSubscriptionCard(),

// const SizedBox(height: 14),
                      // EARNINGS
                      _TodayInsightHeroCard(),

                      SizedBox(height: 20),

                      // OVERVIEW
                      _TodayKpiSection(),

                      SizedBox(height: 22),

                      // ADS
                      AdvertisementSection(),

                      SizedBox(height: 22),

                      // GRAPH
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: _ChartContainer(),
                      ),

                      SizedBox(height: 24),

                      // BOOKINGS
                      _RecentBookingSection(),

                      SizedBox(height: 90),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// CAPTAIN HEADER
// ═══════════════════════════════════════════════════════════════════════════════

class _CaptainHeader extends StatelessWidget {
  const _CaptainHeader();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      elevation: 0,
      toolbarHeight: 88,
      backgroundColor: const Color(0xFF111827),
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: const _CaptainHeaderContent(),
      actions: [
        GetBuilder<NotificationController>(
          builder: (nCtrl) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Stack(
                children: [
                  Container(
                    width: 43,
                    height: 43,
                    margin: const EdgeInsets.symmetric(vertical: 21),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.09),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.07),
                      ),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        Get.find<NotificationController>()
                            .resetNotificationCount();

                        Get.toNamed(RouteHelper.getNotificationRoute());
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/actions/notification.svg',
                        width: 19,
                        height: 19,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  if (nCtrl.unseenNotificationCount > 0)
                    Positioned(
                      right: 0,
                      top: 15,
                      child: Container(
                        height: 18,
                        width: 18,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF4D4F),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF0D1728),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${nCtrl.unseenNotificationCount}',
                            style: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CaptainHeaderContent extends StatelessWidget {
  const _CaptainHeaderContent();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(
      builder: (profileCtrl) {
        final name =
            profileCtrl.providerModel?.content?.providerInfo?.contactPersonName
                ?.split(' ')
                .first ??
            'Partner';

        final imageUrl =
            profileCtrl.providerModel?.content?.providerInfo?.logoFullPath ??
            '';

        final rating =
            profileCtrl.providerModel?.content?.providerInfo?.avgRating
                ?.toString() ??
            '0.0';

        final hour = DateTime.now().hour;

        final greeting = hour < 12
            ? 'good_morning'
            : hour < 17
            ? 'good_afternoon'
            : 'good_evening';

        return GetBuilder<BusinessSettingController>(
          builder: (businessCtrl) {
            final isAvailable = businessCtrl.serviceAvailabilitySettings;

            return SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 4),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isAvailable
                              ? const Color(0xFF4ADE80)
                              : Colors.white.withValues(alpha: 0.18),
                          width: 2,
                        ),
                      ),
                      child: UcAvatar(
                        imageUrl: imageUrl,
                        name: name,
                        radius: 22,
                        showOnlineIndicator: false,
                        isOnline: isAvailable,
                      ),
                    ),

                    const SizedBox(width: 11),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${greeting.trTitle}, $name',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                size: 14,
                                color: Color(0xFFFFC107),
                              ),
                              const SizedBox(width: 3),
                              Text(
                                rating,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withValues(alpha: 0.30),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isAvailable
                                      ? const Color(0xFF4ADE80)
                                      : const Color(0xFF98A2B3),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                isAvailable ? 'Online'.tr : 'Offline'.tr,
                                style: TextStyle(
                                  color: isAvailable
                                      ? const Color(0xFF4ADE80)
                                      : Colors.white.withValues(alpha: 0.55),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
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
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// BRAND BANNER
// ═══════════════════════════════════════════════════════════════════════════════

class _BrandBanner extends StatelessWidget {
  const _BrandBanner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 86,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE4E7EC)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.035),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFF0F2F5)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100000),
                child: Image.asset(
                  'assets/images/captainlogoo.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.business_rounded,
                      color: Color(0xFF1677FF),
                      size: 28,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 13),

            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'D360 Captain',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF101828),
                      letterSpacing: 0,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Your work. Your bookings. Your earnings.',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF667085),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.verified_rounded,
                color: Color(0xFF1677FF),
                size: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// AVAILABILITY
// ═══════════════════════════════════════════════════════════════════════════════

class _AvailabilityStatusCard extends StatelessWidget {
  const _AvailabilityStatusCard();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessSettingController>(
      builder: (ctrl) {
        final isAvailable = ctrl.serviceAvailabilitySettings;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                HapticFeedback.mediumImpact();
                ctrl.toggleServiceAvailabilitySettings();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isAvailable ? const Color(0xFFECFDF3) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isAvailable
                        ? const Color(0xFFA7E8C0)
                        : const Color(0xFFE4E7EC),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.035),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? const Color(0xFFD1FAE5)
                            : const Color(0xFFF2F4F7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.power_settings_new_rounded,
                        color: isAvailable
                            ? const Color(0xFF16A34A)
                            : const Color(0xFF667085),
                        size: 24,
                      ),
                    ),

                    const SizedBox(width: 13),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                isAvailable
                                    ? 'You are online'
                                    : 'You are offline',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF101828),
                                ),
                              ),
                              const SizedBox(width: 7),
                              if (isAvailable)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'ACTIVE',
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF15803D),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          Text(
                            isAvailable
                                ? 'You can receive new booking requests'
                                : 'Go online to receive new bookings',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: isAvailable
                                  ? const Color(0xFF15803D)
                                  : const Color(0xFF667085),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 10),

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 54,
                      height: 32,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? const Color(0xFF16A34A)
                            : const Color(0xFFD0D5DD),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 220),
                        alignment: isAvailable
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// NEXT JOB
// ═══════════════════════════════════════════════════════════════════════════════

class _NextJobActionCard extends StatelessWidget {
  const _NextJobActionCard();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (ctrl) {
        final allActive = [
          ...ctrl.dashboardAcceptedBookingList,
          ...ctrl.dashboardOngoingBookingList,
        ];

        if (allActive.isEmpty) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE4E7EC)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F4F7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.event_available_rounded,
                      color: Color(0xFF667085),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'No active jobs',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF101828),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'New bookings will appear here',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF667085),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final booking = allActive.first;

        final readableId = booking.readableId != null
            ? '#${booking.readableId}'
            : 'booking'.trTitle;

        final serviceName =
            booking.subCategoryName ??
            (booking.detail?.isNotEmpty == true
                ? booking.detail!.first.service?.name ?? ''
                : 'Service');

        final status = booking.bookingStatus ?? 'accepted';

        final scheduleStr = booking.serviceSchedule ?? '';

        String scheduleDisplay = '';

        try {
          if (scheduleStr.isNotEmpty) {
            final schedDate = DateConverter.isoUtcStringToLocalDate(
              scheduleStr,
            );

            scheduleDisplay = DateConverter.dateMonthYearTime(schedDate);
          }
        } catch (_) {
          scheduleDisplay = scheduleStr;
        }

        void openBooking() {
          if (booking.isRepeatBooking == 1) {
            Get.toNamed(
              RouteHelper.getRepeatBookingDetailsRoute(bookingId: booking.id),
            );
          } else {
            Get.toNamed(
              RouteHelper.getBookingDetailsRoute(bookingId: booking.id),
            );
          }
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE0E5EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.045),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: openBooking,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF101828),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'NEXT JOB',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),

                          const SizedBox(width: 7),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF7E6),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  size: 11,
                                  color: Color(0xFFE09B00),
                                ),
                                SizedBox(width: 3),
                                Text(
                                  'ACTION',
                                  style: TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFFB77900),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Spacer(),

                          UcStatusChip(status: status, isSmall: true),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  serviceName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF101828),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  readableId,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF667085),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F4F7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: Color(0xFF344054),
                              size: 21,
                            ),
                          ),
                        ],
                      ),

                      if (scheduleDisplay.isNotEmpty) ...[
                        const SizedBox(height: 15),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.schedule_rounded,
                                  size: 16,
                                  color: Color(0xFF344054),
                                ),
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  scheduleDisplay,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF344054),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 14),

                      Row(
                        children: [
                          Expanded(
                            child: _CaptainActionButton(
                              label: 'View booking',
                              icon: Icons.receipt_long_rounded,
                              filled: true,
                              onTap: openBooking,
                            ),
                          ),

                          const SizedBox(width: 9),

                          Expanded(
                            child: _CaptainActionButton(
                              label: 'All active',
                              icon: Icons.work_outline_rounded,
                              filled: false,
                              onTap: () {
                                Get.to(() => const BookingRequestScreen());
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CaptainActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _CaptainActionButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: filled ? const Color(0xFF101828) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: filled ? null : Border.all(color: const Color(0xFFD0D5DD)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: filled ? Colors.white : const Color(0xFF344054),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: filled ? Colors.white : const Color(0xFF344054),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// QUICK ACTIONS
// ═══════════════════════════════════════════════════════════════════════════════

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick actions',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF101828),
              letterSpacing: 0,
            ),
          ),

          const SizedBox(height: 11),

          Row(
            children: [
              // Expanded(
              //   child: _QuickActionTile(
              //     icon: Icons.assignment_rounded,
              //     title: 'Bookings',
              //     subtitle: 'Manage jobs',
              //     iconColor: const Color(0xFF1677FF),
              //     iconBg: const Color(0xFFEAF2FF),
              //     onTap: () {
              //       Get.to(() => const BookingRequestScreen());
              //     },
              //   ),
              // ),

              // const SizedBox(width: 10),

              Expanded(
                child: _QuickActionTile(
                  icon: Icons.bar_chart_rounded,
                  title: 'Earnings',
                  subtitle: 'View reports',
                  iconColor: const Color(0xFF16A34A),
                  iconBg: const Color(0xFFDCFCE7),
                  onTap: () {
                    Get.to(() => const ReportNavigationView());
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBg;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.iconBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE4E7EC)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF101828),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF667085),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF98A2B3),
                size: 19,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// EARNINGS HERO
// ═══════════════════════════════════════════════════════════════════════════════

class _TodayInsightHeroCard extends StatelessWidget {
  const _TodayInsightHeroCard();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (ctrl) {
        final cards = ctrl.dashboardTopCards;

        if (cards == null) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FF),
                borderRadius: BorderRadius.circular(22),
              ),
            ),
          );
        }

        final acceptedCount = ctrl.dashboardAcceptedBookingList.length;

        final ongoingCount = ctrl.dashboardOngoingBookingList.length;

        final activeJobs = acceptedCount + ongoingCount;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                Get.to(() => const ReportNavigationView());
              },
              child: Container(
                padding: const EdgeInsets.all(21),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0D1728), Color(0xFF1B2A41)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF101828).withValues(alpha: 0.16),
                      blurRadius: 22,
                      offset: const Offset(0, 9),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.09),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'TODAY',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                        ),

                        const Spacer(),

                        const Icon(
                          Icons.arrow_outward_rounded,
                          color: Colors.white70,
                          size: 19,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "today's_earnings".trTitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.58),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      PriceConverter.convertPrice(
                        cards.totalEarning ?? 0,
                        isShowLongPrice: false,
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Container(
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.09),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        _MiniHeroStat(
                          icon: Icons.work_outline_rounded,
                          value: '$activeJobs',
                          label: 'Active jobs',
                        ),

                        const SizedBox(width: 25),

                        Container(
                          width: 1,
                          height: 31,
                          color: Colors.white.withValues(alpha: 0.12),
                        ),

                        const SizedBox(width: 25),

                        const _MiniHeroStat(
                          icon: Icons.trending_up_rounded,
                          value: 'Today',
                          label: 'Performance',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MiniHeroStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _MiniHeroStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white.withValues(alpha: 0.55), size: 17),
        const SizedBox(width: 7),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.48),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TODAY OVERVIEW
// ═══════════════════════════════════════════════════════════════════════════════

class _TodayKpiSection extends StatelessWidget {
  const _TodayKpiSection();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (ctrl) {
        return GetBuilder<UserProfileController>(
          builder: (profileCtrl) {
            final cards = ctrl.dashboardTopCards;

            if (cards == null) {
              return const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: UcStatCardShimmer(count: 2),
              );
            }

            final double receivable =
                double.tryParse(
                  profileCtrl
                          .providerModel
                          ?.content
                          ?.providerInfo
                          ?.owner
                          ?.account
                          ?.accountReceivable ??
                      '0',
                ) ??
                0;

            final double payable =
                double.tryParse(
                  profileCtrl
                          .providerModel
                          ?.content
                          ?.providerInfo
                          ?.owner
                          ?.account
                          ?.accountPayable ??
                      '0',
                ) ??
                0;

            final double withdrawable = (receivable > payable)
                ? (receivable - payable)
                : 0;

            final acceptedCount = ctrl.dashboardAcceptedBookingList.length;

            final ongoingCount = ctrl.dashboardOngoingBookingList.length;

            final activeJobs = acceptedCount + ongoingCount;

            final rating =
                profileCtrl.providerModel?.content?.providerInfo?.avgRating
                    ?.toString() ??
                '0.0';

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Today's overview",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF101828),
                                letterSpacing: 0,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Everything you need, right here',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF667085),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 13),

                  Row(
                    children: [
                      Expanded(
                        child: _CaptainMetricCard(
                          title: 'Total earning',
                          value: PriceConverter.convertPrice(
                            cards.totalEarning ?? 0,
                            isShowLongPrice: false,
                          ),
                          icon: Icons.account_balance_wallet_rounded,
                          iconColor: const Color(0xFF16A34A),
                          iconBackground: const Color(0xFFDCFCE7),
                          onTap: () {
                            Get.to(() => const ReportNavigationView());
                          },
                        ),
                      ),

                      const SizedBox(width: 10),

                  //     Expanded(
                  //       child: _CaptainMetricCard(
                  //         title: 'Active jobs',
                  //         value: '$activeJobs',
                  //         icon: Icons.local_activity_rounded,
                  //         iconColor: D360Colors.brandBlue,
                  //         iconBackground: const Color(0xFFE8F1FF),
                  //         onTap: () {
                  //           Get.to(() => const BookingRequestScreen());
                  //         },
                  //       ),
                  //     ),
                    ],
                  ),

                  // const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: _CaptainMetricCard(
                          title: 'Available balance',
                          value: PriceConverter.convertPrice(
                            withdrawable,
                            isShowLongPrice: false,
                          ),
                          icon: Icons.payments_rounded,
                          iconColor: const Color(0xFF7C3AED),
                          iconBackground: const Color(0xFFF0EAFE),
                          onTap: () {
                            Get.to(() => const ReportNavigationView());
                          },
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: _CaptainMetricCard(
                          title: 'Rating',
                          value: rating,
                          icon: Icons.star_rounded,
                          iconColor: const Color(0xFFE09B00),
                          iconBackground: const Color(0xFFFFF4D6),
                          onTap: () {
                            if (Get.find<UserProfileController>()
                                .checkAvailableFeatureInSubscriptionPlan(
                                  featureType: 'review',
                                )) {
                              Get.to(() => const ProviderReviewScreen());
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _CaptainMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final VoidCallback onTap;

  const _CaptainMetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE4E7EC)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.025),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 19),
              ),

              const SizedBox(height: 13),

              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF667085),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// CHART
// ═══════════════════════════════════════════════════════════════════════════════

class _ChartContainer extends StatelessWidget {
  const _ChartContainer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 17, bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const EarningStatisticsWidget(),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// RECENT BOOKINGS
// ═══════════════════════════════════════════════════════════════════════════════

class _RecentBookingSection extends StatelessWidget {
  const _RecentBookingSection();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (ctrl) {
        final activities = ctrl.dashboardRecentActivityList;

        if (activities.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent activity',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF101828),
                            letterSpacing: 0,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Your latest booking activity',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF667085),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        Get.to(() => const BookingRequestScreen());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE4E7EC)),
                        ),
                        child: const Row(
                          children: [
                            Text(
                              'View all',
                              style: TextStyle(
                                color: Color(0xFF1677FF),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 3),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 15,
                              color: Color(0xFF1677FF),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            ...activities.take(5).map((booking) {
              final String readableId = booking.readableId != null
                  ? '#${booking.readableId}'
                  : 'booking'.trTitle;

              final String serviceName =
                  booking.subCategoryName ??
                  (booking.detail?.isNotEmpty == true
                      ? booking.detail!.first.service?.name ?? ''
                      : '');

              final String status = booking.bookingStatus ?? 'pending';

              final String price = PriceConverter.convertPrice(
                double.tryParse('${booking.totalBookingAmount ?? 0}') ?? 0,
                isShowLongPrice: false,
              );

              String time = '';

              try {
                time = DateConverter.dateMonthYearTime(
                  DateConverter.isoUtcStringToLocalDate(
                    booking.createdAt ?? '',
                  ),
                );
              } catch (_) {
                time = booking.createdAt ?? '';
              }

              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      if (booking.isRepeatBooking == 1) {
                        Get.toNamed(
                          RouteHelper.getRepeatBookingDetailsRoute(
                            bookingId: booking.id,
                          ),
                        );
                      } else {
                        Get.toNamed(
                          RouteHelper.getBookingDetailsRoute(
                            bookingId: booking.id,
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE4E7EC)),
                      ),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              UcAvatar(
                                imageUrl: booking.subCategoryImageFullPath,
                                name: serviceName.isNotEmpty
                                    ? serviceName
                                    : 'Service',
                                radius: 22,
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF16A34A),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(width: 11),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        serviceName.isNotEmpty
                                            ? serviceName
                                            : readableId,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(0xFF101828),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 7),
                                    UcStatusChip(status: status, isSmall: true),
                                  ],
                                ),

                                const SizedBox(height: 5),

                                Row(
                                  children: [
                                    Text(
                                      readableId,
                                      style: const TextStyle(
                                        color: Color(0xFF98A2B3),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(width: 7),

                                    Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFD0D5DD),
                                        shape: BoxShape.circle,
                                      ),
                                    ),

                                    const SizedBox(width: 7),

                                    Expanded(
                                      child: Text(
                                        time,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(0xFF98A2B3),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 9),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                price,
                                style: const TextStyle(
                                  color: Color(0xFF101828),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),

                              const SizedBox(height: 5),

                              const Icon(
                                Icons.chevron_right_rounded,
                                color: Color(0xFF98A2B3),
                                size: 18,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
