import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/feature/notifications/widget/notification_shimmer.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// D360 Notification Screen — Light Theme Operational Screen
// ═══════════════════════════════════════════════════════════════════════════════
class NotificationScreen extends StatefulWidget {
  final String? fromNotificationPage;
  const NotificationScreen({super.key, this.fromNotificationPage});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    Get.find<NotificationController>().getNotifications(1, reload: true);
  }

  @override
  Widget build(BuildContext context) {
    return CustomPopScopeWidget(
      child: Scaffold(
        backgroundColor: D360Colors.backgroundGray,
        appBar: _NotificationAppBar(
          fromNotification: widget.fromNotificationPage == 'notification',
        ),
        body: GetBuilder<NotificationController>(builder: (ctrl) {
          if (ctrl.notificationModel == null) {
            return const NotificationShimmer();
          }

          if (ctrl.dateList.isEmpty) {
            return const _EmptyNotifications();
          }

          return RefreshIndicator(
            color: D360Colors.brandBlue,
            backgroundColor: Colors.white,
            onRefresh: () async => ctrl.getNotifications(1),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    physics: const AlwaysScrollableScrollPhysics(),
                    controller: ctrl.scrollController,
                    itemCount: ctrl.dateList.length,
                    itemBuilder: (context, index0) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Date Group Header
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                            child: Text(
                              ctrl.dateList[index0].toString(),
                              style: ucCaption.copyWith(
                                fontSize: 11,
                                letterSpacing: 0.8,
                                color: D360Colors.textSecondaryLight,
                                fontWeight: FontWeight.w600,
                              ),
                              textDirection: TextDirection.ltr,
                            ),
                          ),

                          // Notification cards for this date
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? D360Colors.darkCard
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? D360Colors.cardBorder
                                    : D360Colors.cardBorder,
                              ),
                              boxShadow: ucCardShadow,
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ctrl.notificationList[index0].length,
                              separatorBuilder: (context, index) => const Divider(
                                height: 1,
                                indent: 62,
                                color: D360Colors.dividerLight,
                              ),
                              itemBuilder: (context, index1) {
                                final notif =
                                    ctrl.notificationList[index0][index1];
                                return InkWell(
                                  onTap: () => showDialog(
                                    context: context,
                                    builder: (_) => ImageDialog(
                                      imageUrl:
                                          '${notif.coverImageFullPath}',
                                      title:
                                          notif.title.toString().trim(),
                                      subTitle: '${notif.description}',
                                    ),
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 12),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Icon / Image
                                        Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            color: D360Colors.blue50,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child:
                                              notif.coverImageFullPath?.isNotEmpty ==
                                                      true
                                                  ? ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(10),
                                                      child: CustomImage(
                                                        image:
                                                            '${notif.coverImageFullPath}',
                                                        height: 40,
                                                        width: 40,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    )
                                                  : const Icon(
                                                      Icons
                                                          .notifications_outlined,
                                                      size: 20,
                                                      color: D360Colors.brandBlue,
                                                    ),
                                        ),

                                        const SizedBox(width: 12),

                                        // Content
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                notif.title
                                                        .toString()
                                                        .trim(),
                                                style: d360H3.copyWith(
                                                  fontSize: 14,
                                                  color: D360Colors.textPrimaryLight,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Text(
                                                '${notif.description}',
                                                style: d360Body.copyWith(
                                                  fontSize: 12,
                                                  color: D360Colors.textSecondaryLight,
                                                ),
                                                maxLines: 2,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(width: 8),

                                        // Time
                                        Text(
                                          DateConverter
                                              .convertStringTimeOnly(
                                                  DateConverter
                                                      .isoUtcStringToLocalDate(
                                                          notif.createdAt)),
                                          style: ucCaption.copyWith(
                                            fontSize: 10,
                                            color: D360Colors.textSecondaryLight,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Pagination loading
                if (ctrl.paginationLoading)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(
                      color: D360Colors.brandBlue,
                      strokeWidth: 2,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// ─── App Bar ──────────────────────────────────────────────────────────────────
class _NotificationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final bool fromNotification;

  const _NotificationAppBar({
    required this.fromNotification,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: D360Colors.ucBlack,
        ),
        onPressed: () {
          if (fromNotification) {
            Get.offAllNamed(RouteHelper.getInitialRoute());
          } else {
            Get.back();
          }
        },
      ),
      title: Text(
        'notifications'.tr,
        style: d360H2.copyWith(
          fontSize: 18,
          color: D360Colors.textPrimaryLight,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: D360Colors.dividerLight,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(57);
}

// ─── Empty State ──────────────────────────────────────────────────────────────
class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.notifications_none_outlined,
            size: 72,
            color: D360Colors.textSecondaryLight,
          ),
          const SizedBox(height: 16),
          Text(
            'empty_notifications'.tr,
            style: d360H3.copyWith(
              fontSize: 16,
              color: D360Colors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'no_notifications_yet'.tr,
            style: ucLabelSm.copyWith(
              fontSize: 13,
              color: D360Colors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
