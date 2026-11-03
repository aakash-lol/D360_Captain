import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class DashBoardRepo{
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  DashBoardRepo({required this.apiClient,required this.sharedPreferences});

  Future<Response> getDashBoardData() async {
    return await apiClient.getData("${AppConstants.dashboardUri}?sections=top_cards,earning_stats,booking_stats,recent_bookings,my_subscriptions,serviceman_list,customized_post,additional_info_count");
  }

  Future<Response> getYearlyDashBoardChartData(String year) async {
    return await apiClient.getData("${AppConstants.dashboardUri}?sections=earning_stats&stats_type=full_year&year=$year");
  }

  Future<Response> getMonthlyDashBoardChartData(String year, String month) async {
    return await apiClient.getData("${AppConstants.dashboardUri}?sections=earning_stats&stats_type=full_month&year=$year&month=$month");
  }

  Future<Response> getDigitalPaymentMethodData() async {
    Response response = await apiClient.getData(AppConstants.paymentUri,headers: AppConstants.configHeader);
    return response;
  }

  Future<Response> getAcceptedBookings() async {
    return await apiClient.postData(AppConstants.bookingListUrl,
        {"limit": 10, "offset": 1, "booking_status": "accepted", "service_type": "all"});
  }

  Future<Response> getOngoingBookings() async {
    return await apiClient.postData(AppConstants.bookingListUrl,
        {"limit": 10, "offset": 1, "booking_status": "ongoing", "service_type": "all"});
  }

  Future<Response> getEarningData() async {
    return await apiClient.getData(AppConstants.earningDataUrl);
  }

  Future<Response> getBusinessOverviewData(Map<String, dynamic> body) async {
    return await apiClient.postData(
      "${AppConstants.getBusinessOverviewList}?limit=20&offset=1",
      body,
    );
  }
}