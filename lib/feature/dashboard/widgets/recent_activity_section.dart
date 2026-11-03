import 'package:d360captain/feature/dashboard/widgets/recent_activity_graph.dart';
import 'package:d360captain/feature/dashboard/widgets/recent_activity_list_view.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';


class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(builder: (dashboardController){
      return dashboardController.dashboardAcceptedBookingList.isEmpty && dashboardController.dashboardRecentActivityList.isEmpty && dashboardController.dashboardOngoingBookingList.isEmpty && dashboardController.dashboardCustomizedPostList.isEmpty ?
      const SizedBox()
      : Container(
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: context.customThemeColors.cardBottomShadow
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeDefault,
                vertical: Dimensions.paddingSizeDefault,
              ),
              child: Row(
                children: [
                  Text("recent_booking_activities".tr,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeDefault,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(width: 20, height: 2,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  InkWell(
                    onTap: () => dashboardController.changeRecentActivityView(),
                    child: Image.asset(dashboardController.showRecentActivityList ? Images.recentActivityGraph : Images.recentActivityList, width: 20),
                  ),
                ],
              ),
            ),

            dashboardController.showRecentActivityList ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBar(
                  controller: dashboardController.tabController,
                  unselectedLabelColor: Colors.grey,
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: Theme.of(context).primaryColor,
                  labelColor:  Theme.of(context).primaryColor,
                  labelStyle: robotoMedium,
                  indicatorWeight: 1,
                  tabAlignment: TabAlignment.start,

                  tabs:  [
                    SizedBox(height: 35, child:Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text("Accepted Bookings".tr, style: robotoMedium,),
                      const SizedBox(width: 4),
                      _BookingCountBadge(count: dashboardController.dashboardAcceptedBookingList.length),
                    ]),),),
                    SizedBox(height: 35, child:Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text("normal_booking".tr, style: robotoMedium,),
                      const SizedBox(width: 4),
                      _BookingCountBadge(count: dashboardController.dashboardRecentActivityList.length),
                    ]),),),
                    SizedBox(height: 35, child:Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text("ongoing_bookings".tr, style: robotoMedium,),
                      const SizedBox(width: 4),
                      _BookingCountBadge(count: dashboardController.dashboardOngoingBookingList.length),
                    ]),),),
                  ],
                  onTap: (index){
                    dashboardController.changeTypeOfShowBookingStatus(tabIndex: index);
                  },
                ),
                SizedBox(height: Dimensions.paddingSizeDefault),

                const RecentActivityListView(),
              ],
            ) : const RecentActivityGraph(),
          ],
        ),
      );
    });
  }
}

class _BookingCountBadge extends StatelessWidget {
  final int count;
  const _BookingCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count.toString(),
        style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Colors.white),
      ),
    );
  }
}
