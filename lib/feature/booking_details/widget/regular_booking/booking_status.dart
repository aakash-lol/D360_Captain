import 'package:d360captain/feature/booking_details/widget/timeline/connectors.dart';
import 'package:d360captain/feature/booking_details/widget/timeline/indicator_theme.dart';
import 'package:d360captain/feature/booking_details/widget/timeline/indicators.dart';
import 'package:d360captain/feature/booking_details/widget/timeline/timeline_theme.dart';
import 'package:d360captain/feature/booking_details/widget/timeline/timeline_tile_builder.dart';
import 'package:d360captain/feature/booking_details/widget/timeline/timelines.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';


class BookingStatus extends StatefulWidget {
  final String? bookingId;
  final bool isSubBooking;
  const BookingStatus({super.key,  this.bookingId, required this.isSubBooking});

  @override
  State<BookingStatus> createState() => _BookingStatusState();
}

class _BookingStatusState extends State<BookingStatus> {

  @override
  void initState() {
    super.initState();
    Get.find<BookingDetailsController>().updateServicePageCurrentState(BookingDetailsTabControllerState.status, shouldUpdate: false);
  }
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingDetailsController>(builder: (bookingDetailsController){

      final bookingDetailsContent = widget.isSubBooking ? bookingDetailsController.subBookingDetails : bookingDetailsController.bookingDetails;

      if(bookingDetailsContent == null && bookingDetailsContent?.content == null){
        return const Center(child: BookingDetailsShimmer());
      } else if( bookingDetailsController.bookingDetails != null && bookingDetailsController.bookingDetails!.content ==null){
        return SizedBox(height: Get.height * 0.7, child: BookingEmptyScreen (bookingId: widget.bookingId,));

      }else{
        final bookingDetails = widget.isSubBooking
            ? bookingDetailsController.subBookingDetails!.content!
            : bookingDetailsController.bookingDetails!.content!;

        final String status = bookingDetails.bookingStatus ?? 'pending';
        final bool isPaid = bookingDetails.isPaid == 1;
        final Color primary = Theme.of(context).primaryColor;
        final bool isDark = Get.isDarkMode;
        final Color statusColor =
            context.customThemeColors.buttonTextColorMap[status] ?? primary;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Summary chips row ───────────────────────────────────────
              Row(
                children: [
                  // Booking Status chip
                  Expanded(
                    child: _StatusInfoCard(
                      icon: Icons.info_outline_rounded,
                      label: 'booking_status'.trTitle,
                      value: status.trTitle,
                      valueColor: isDark ? Theme.of(context).primaryColorLight : statusColor,
                      iconColor: primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Payment Status chip
                  Expanded(
                    child: _StatusInfoCard(
                      icon: isPaid
                          ? Icons.check_circle_outline_rounded
                          : Icons.radio_button_unchecked_rounded,
                      label: 'payment_status'.trTitle,
                      value: isPaid ? 'paid'.trTitle : 'unpaid'.trTitle,
                      valueColor: isPaid ? Colors.green : Theme.of(context).colorScheme.error,
                      iconColor: isPaid ? Colors.green : Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ── Date cards ──────────────────────────────────────────────
              _StatusInfoCard(
                icon: Icons.calendar_today_rounded,
                label: 'booking_date'.trTitle,
                value: DateConverter.dateMonthYearTime(
                  DateConverter.isoUtcStringToLocalDate(bookingDetails.createdAt!),
                ),
                valueColor: Theme.of(context).textTheme.bodyLarge!.color,
                iconColor: primary,
                isFullWidth: true,
              ),

              if (bookingDetails.serviceSchedule != null) ...[
                const SizedBox(height: 10),
                _StatusInfoCard(
                  icon: Icons.schedule_rounded,
                  label: 'scheduled_date'.trTitle,
                  value: DateConverter.dateMonthYearTime(
                    DateTime.tryParse(bookingDetails.serviceSchedule!),
                  ),
                  valueColor: primary,
                  iconColor: primary,
                  isFullWidth: true,
                ),
              ],

              const SizedBox(height: 20),

              // ── Timeline ────────────────────────────────────────────────
              Row(
                children: [
                  Icon(Icons.timeline_rounded, size: 16, color: primary),
                  const SizedBox(width: 8),
                  Text(
                    'status'.trTitle,
                    style: robotoBold.copyWith(fontSize: 14, color: primary),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Timeline1(
                bookingDetails: bookingDetails,
                statusHistories: bookingDetails.statusHistories,
                scheduleHistories: bookingDetails.scheduleHistories,
                increment: bookingDetails.scheduleHistories!.length > 1 &&
                        bookingDetails.statusHistories!.isNotEmpty
                    ? 2
                    : 1,
              ),

              const SizedBox(height: Dimensions.paddingSizeExtraLarge),
            ],
          ),
        );
      }
    });
  }
}

/// Premium status info chip card used in the booking status tab.
class _StatusInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final Color? valueColor;
  final bool isFullWidth;

  const _StatusInfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    this.valueColor,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;

    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : iconColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
          width: 0.8,
        ),
      ),
      child: isFullWidth
          ? Row(
              children: [
                Icon(icon, size: 16, color: iconColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: robotoRegular.copyWith(
                          fontSize: 11,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        value,
                        style: robotoMedium.copyWith(
                          fontSize: 13,
                          color: valueColor ?? Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 14, color: iconColor),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        label,
                        style: robotoRegular.copyWith(
                          fontSize: 11,
                          color: Theme.of(context).hintColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: robotoBold.copyWith(
                    fontSize: 14,
                    color: valueColor ?? Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
    );
  }
}



class Timeline1 extends StatelessWidget {
  final BookingDetailsContent? bookingDetails;
 final List<StatusHistories>? statusHistories;
 final List<ScheduleHistories>? scheduleHistories;
 final int increment;
 const Timeline1({super.key, required this.statusHistories, this.scheduleHistories, required this.increment, this.bookingDetails});

  @override
  Widget build(BuildContext context) {

    return Timeline.tileBuilder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      theme: TimelineThemeData(
      nodePosition: 0,
      indicatorTheme: const IndicatorThemeData(position: 0, size: 30.0)),
      padding: EdgeInsets.symmetric(vertical: 20.0,horizontal: Get.find<LocalizationController>().isLtr?0:10),
      builder: TimelineTileBuilder.connected(connectionDirection: ConnectionDirection.before,

        itemCount: statusHistories!.length+increment,

        contentsBuilder: (_, index) {

        return Padding(padding:  const EdgeInsets.only(left: 20.0,bottom: 20.0,top: 7,right: 10), child:
          index==0?
          Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${'booking_placed_by'.tr} ${scheduleHistories![index].user!=null?scheduleHistories![index].user!.firstName:"customer".tr} "
                  "${scheduleHistories![index].user!=null?scheduleHistories![index].user!.lastName:""}",
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text(DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(scheduleHistories![index].createdAt!)),
                style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: Theme.of(context).secondaryHeaderColor,
                ),
                textDirection: TextDirection.ltr,
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
            ],
          )


          :index==1 && statusHistories!.isNotEmpty ?
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${'booking'.tr} ${statusHistories![index-1].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
                    "${statusHistories![index-1].user?.userType.toString().tr} ",
                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault,),
              ),


              const SizedBox(height: Dimensions.paddingSizeSmall),
              statusHistories![index-1].user?.userType != 'provider-admin'?
              Text("${statusHistories![index-1].user?.firstName ?? ""} ${statusHistories![index-1].user?.lastName ?? ""}",
                style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: Theme.of(context).secondaryHeaderColor,
                ),
              ): Text(Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyName??"",
                style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: Theme.of(context).secondaryHeaderColor,
                ),
              ),


              const SizedBox(height: Dimensions.paddingSizeSmall,),

              Text(DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(statusHistories![index-1].updatedAt!)),
                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,color: Theme.of(context).secondaryHeaderColor),
                textDirection: TextDirection.ltr,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault,),
            ],
          )

          :index==2 && scheduleHistories!.length>1?
          Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: (scheduleHistories!.length-1)*80,

                child: ListView.builder(itemBuilder: (_,index){
                  return  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${'booking_schedule_changed_by'.tr} ${scheduleHistories![index+1].user!.userType.toString().tr}",
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault,),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall,),

                      if(scheduleHistories![index+1].user!.userType!='provider-admin')
                        Text("${scheduleHistories![index+1].user?.firstName.toString()} ${scheduleHistories![index+1].user?.lastName.toString()}",
                          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).secondaryHeaderColor),
                          textDirection: TextDirection.ltr,
                        ),
                      if(scheduleHistories![index+1].user!.userType=='provider-admin')
                        Text("${bookingDetails?.provider?.companyName??""} ",
                          style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).secondaryHeaderColor),
                          textDirection: TextDirection.ltr,
                        ),
                      const SizedBox(height: Dimensions.paddingSizeSmall,),
                      Text(DateConverter.dateMonthYearTime(DateTime.tryParse(scheduleHistories![index+1].schedule!)),
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).secondaryHeaderColor),
                        textDirection: TextDirection.ltr,
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraSmall,),

                    ],
                  );},
                  shrinkWrap:true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: scheduleHistories!.length-1,
                ),
              ),
            ],
          )
            :Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${'booking'.tr} ${statusHistories![index-increment].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
                    "${statusHistories![index-increment].user?.userType.toString().tr} ",
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
                ),

                const SizedBox(height: Dimensions.paddingSizeSmall),
                statusHistories![index-increment].user?.userType != 'provider-admin'?
                Text("${statusHistories![index-increment].user?.firstName} ${statusHistories![index-increment].user?.lastName ?? ""}",
                  style: robotoRegular.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    color: Theme.of(context).secondaryHeaderColor,
                  ),
                ):Text(Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyName??"",
                  style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: Theme.of(context).secondaryHeaderColor,
                  )
                ),

                const SizedBox(height: Dimensions.paddingSizeSmall),

                Text(DateConverter.dateMonthYearTime(DateConverter
                    .isoUtcStringToLocalDate(statusHistories![index-increment].updatedAt!)),
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,color: Theme.of(context).secondaryHeaderColor),
                  textDirection: TextDirection.ltr,
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault,),
              ],
          ),
        );},

        connectorBuilder: (_, index, _) => SolidLineConnector(color: Theme.of(context).primaryColor),

        indicatorBuilder: (_, index) {
          return DotIndicator(
            color: Theme.of(context).primaryColor,
            child: Center(child : Icon(Icons.check,color:light.cardColor)),
          );
        },
      ),
    );
  }
}