import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class MySubscriptionSection extends StatelessWidget {
  const MySubscriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (dashboardController){
        return dashboardController.dashboardSubscriptionList.isEmpty ?
        const SizedBox() : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeDefault),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(
                children: [
                  Text("mySubscription".tr,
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
                ],
              ),
              GestureDetector(
                onTap: () => Get.toNamed(RouteHelper.getMySubscriptionRoute()),
                child: Text("view_all".tr,
                  style: robotoMedium.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    decoration: TextDecoration.underline,
                    color: Theme.of(context).primaryColor,
                    decorationColor: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ]),
          ),

          Container(height: 120,
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: context.customThemeColors.cardBottomShadow
            ),
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 100,
              child: ListView.builder(scrollDirection: Axis.horizontal,
                  itemBuilder:(context, index) {
                if(dashboardController.dashboardSubscriptionList[index].subCategory!=null){
                  return SubscriptionCardItem(subscriptionModelData: dashboardController.dashboardSubscriptionList[index], index: index,);
                }else{
                  return const SizedBox();
                }
                 },
                  physics: ClampingScrollPhysics(),
                  itemCount: dashboardController.dashboardSubscriptionList.length
              ),
            ),
          ),

        ],);
    },);
  }
}
