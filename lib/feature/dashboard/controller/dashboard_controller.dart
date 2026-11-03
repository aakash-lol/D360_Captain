import 'package:d360captain/feature/custom_post/model/post_model.dart';
import 'package:d360captain/feature/dashboard/model/additional_info_count.dart';
import 'package:d360captain/feature/dashboard/model/earnig_data_model.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

enum EarningType{monthly, yearly}
class  DashboardController extends GetxController with GetSingleTickerProviderStateMixin implements GetxService {
  final DashBoardRepo dashBoardRepo;

  DashboardController({required this.dashBoardRepo});

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(vsync: this, length: 3);
    _selectedYear = DateTime.now().year.toString();
    _selectedMonth = _getMonthName(DateTime.now().month);
    // Initialize charts with default empty data to prevent rendering issues
    _initializeEmptyMonthlyChart(DateTime.now().month, DateTime.now().year);
    _initializeEmptyYearlyChart();
  }


  TabController? tabController;

  DashboardTopCards? dashboardTopCards;
  AdditionalInfoCount? additionalInfoCount;

  List<DashboardServicemanModel> dashboardServicemanList =[];
  List<DashboardRecentActivityModel> dashboardAcceptedBookingList=[];
  List<DashboardRecentActivityModel> dashboardRecentActivityList=[];
  List<DashboardRecentActivityModel> dashboardOngoingBookingList=[];
  List<SubscriptionModelData> dashboardSubscriptionList=[];
  List<PostData> dashboardCustomizedPostList = [];

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  bool _showNormalBooking = true;
  bool get showNormalBooking => _showNormalBooking;

  bool _showRecentActivityList = true;
  bool get showRecentActivityList => _showRecentActivityList;

  double? _businessReportTotalEarning;

  int _paymentMethodIndex = -1;

  // Chart related properties
  EarningType _chartType = EarningType.monthly;
  EarningType get getChartType => _chartType;

  String _selectedYear = '';
  String get selectedYear => _selectedYear;

  String _selectedMonth = 'january';
  String get selectedMonth => _selectedMonth;

  List<FlSpot> _monthlyChartList = [];
  List<FlSpot> get monthlyChartList => _monthlyChartList;

  List<FlSpot> _yearlyChartList = [];
  List<FlSpot> get yearlyChartList => _yearlyChartList;

  double _mmM = 100;
  double get mmM => _mmM;

  double _mmY = 100;
  double get mmY => _mmY;

  String _getMonthName(int month) {
    const months = ['january', 'february', 'march', 'april', 'may', 'june',
      'july', 'august', 'september', 'october', 'november', 'december'];
    return months[month - 1];
  }



  int get paymentMethodIndex => _paymentMethodIndex;



  EarningDataModel? _earningDataModel;
  EarningDataModel? get earningDataModel => _earningDataModel;


  void changeTypeOfShowBookingStatus({bool? status, int? tabIndex, bool shouldUpdate = true}){
    if(tabIndex != null) {
      _selectedTabIndex = tabIndex;
      _showNormalBooking = tabIndex == 1;
    } else if(status != null) {
      _showNormalBooking = status;
      _selectedTabIndex = status ? 1 : 3;
      if(status){
        tabController?.index = 1;
      }
    }
    if(shouldUpdate){
      update();
    }
  }
  void changeRecentActivityView({bool? status, bool shouldUpdate = true}){
    if(status != null){
      _showRecentActivityList = status;
    }else{
      _showRecentActivityList = !_showRecentActivityList;
    }
    if(shouldUpdate){
      update();
    }
  }


  Future<void> getEarningData() async {
    if (Get.find<AuthController>().isDemoUser()) {
      _earningDataModel = EarningDataModel(
        thisWeek: EarningData(total: 2500, change: 12.5),
        thisMonth: EarningData(total: 12500, change: 8.4),
        thisYear: EarningData(total: 85000, change: 15.2),
      );
      update();
      return;
    }
    // Fetch data from business report APIs which return correct data
    await _fetchEarningFromBusinessReport();
    update();
  }

  Future<void> _fetchEarningFromBusinessReport() async {
    try {
      // Fetch all-time data for total earning
      Response allTimeResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "all_time",
      });

      // Fetch this week data
      Response thisWeekResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "this_week",
      });

      // Fetch last week data for change calculation
      Response lastWeekResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "last_week",
      });

      // Fetch this month data
      Response thisMonthResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "this_month",
      });

      // Fetch last month data for change calculation
      Response lastMonthResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "last_month",
      });

      // Fetch this year data
      Response thisYearResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "this_year",
      });

      // Fetch last year data for change calculation
      Response lastYearResponse = await dashBoardRepo.getBusinessOverviewData({
        "date_range": "last_year",
      });

      double totalEarning = 0;
      double thisWeekTotal = 0;
      double lastWeekTotal = 0;
      double thisMonthTotal = 0;
      double lastMonthTotal = 0;
      double thisYearTotal = 0;
      double lastYearTotal = 0;

      // Parse all-time total earning
      if (allTimeResponse.statusCode == 200 && allTimeResponse.body['content'] != null) {
        List<dynamic>? amounts = allTimeResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            totalEarning += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse this week earning
      if (thisWeekResponse.statusCode == 200 && thisWeekResponse.body['content'] != null) {
        List<dynamic>? amounts = thisWeekResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            thisWeekTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse last week earning
      if (lastWeekResponse.statusCode == 200 && lastWeekResponse.body['content'] != null) {
        List<dynamic>? amounts = lastWeekResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            lastWeekTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse this month earning
      if (thisMonthResponse.statusCode == 200 && thisMonthResponse.body['content'] != null) {
        List<dynamic>? amounts = thisMonthResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            thisMonthTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse last month earning
      if (lastMonthResponse.statusCode == 200 && lastMonthResponse.body['content'] != null) {
        List<dynamic>? amounts = lastMonthResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            lastMonthTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse this year earning
      if (thisYearResponse.statusCode == 200 && thisYearResponse.body['content'] != null) {
        List<dynamic>? amounts = thisYearResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            thisYearTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Parse last year earning
      if (lastYearResponse.statusCode == 200 && lastYearResponse.body['content'] != null) {
        List<dynamic>? amounts = lastYearResponse.body['content']['amounts'];
        if (amounts != null) {
          for (var amount in amounts) {
            lastYearTotal += double.tryParse(amount['provider_earning']?.toString() ?? '0') ?? 0;
          }
        }
      }

      // Calculate percentage changes
      double weekChange = lastWeekTotal > 0 ? ((thisWeekTotal - lastWeekTotal) / lastWeekTotal) * 100 : 0;
      double monthChange = lastMonthTotal > 0 ? ((thisMonthTotal - lastMonthTotal) / lastMonthTotal) * 100 : 0;
      double yearChange = lastYearTotal > 0 ? ((thisYearTotal - lastYearTotal) / lastYearTotal) * 100 : 0;

      // Store the business report total earning and apply if dashboardTopCards is ready
      _businessReportTotalEarning = totalEarning;
      if (dashboardTopCards != null) {
        dashboardTopCards = DashboardTopCards(
          totalEarning: totalEarning,
          totalSubscribedServices: dashboardTopCards!.totalSubscribedServices,
          totalServiceMan: dashboardTopCards!.totalServiceMan,
          totalBookingServed: dashboardTopCards!.totalBookingServed,
        );
      }

      // Update earning data model
      _earningDataModel = EarningDataModel(
        thisWeek: EarningData(total: thisWeekTotal, change: double.parse(weekChange.toStringAsFixed(1))),
        thisMonth: EarningData(total: thisMonthTotal, change: double.parse(monthChange.toStringAsFixed(1))),
        thisYear: EarningData(total: thisYearTotal, change: double.parse(yearChange.toStringAsFixed(1))),
      );
    } catch (e) {
      // Fallback to original API if business report fails
      Response response = await dashBoardRepo.getEarningData();
      if (response.statusCode == 200) {
        _earningDataModel = EarningDataModel.fromJson(response.body['content']);
      }
    }
  }


  Future<void> getDashboardData({bool reload = false}) async {
    if (Get.find<AuthController>().isDemoUser()) {
      dashboardTopCards = DashboardTopCards(
        totalEarning: 12500.0,
        totalSubscribedServices: 12,
        totalServiceMan: 8,
        totalBookingServed: 45,
      );
      dashboardRecentActivityList = [];
      dashboardSubscriptionList = [];
      dashboardServicemanList = [];
      dashboardCustomizedPostList = [];
      additionalInfoCount = AdditionalInfoCount(
        customizedPostCount: 3,
        advertisementCount: 2,
        pendingBookingCount: 5,
      );
      update();
      return;
    }

    if(reload){
      dashboardTopCards = null;
    }

    Response response = await dashBoardRepo.getDashBoardData();

    if(response.statusCode==200){
      dashboardTopCards = DashboardTopCards.fromJson(response.body['content'][0]['top_cards']);

      // Override total earning with business report value if available (more accurate per-provider calculation)
      if (_businessReportTotalEarning != null) {
        dashboardTopCards = DashboardTopCards(
          totalEarning: _businessReportTotalEarning!,
          totalSubscribedServices: dashboardTopCards!.totalSubscribedServices,
          totalServiceMan: dashboardTopCards!.totalServiceMan,
          totalBookingServed: dashboardTopCards!.totalBookingServed,
        );
      }

      dashboardRecentActivityList = [];
      List<dynamic> resentList = response.body['content'][3]['recent_bookings'];
      for (var element in resentList) {
        DashboardRecentActivityModel booking = DashboardRecentActivityModel.fromJson(element);
        // Filter out accepted and ongoing bookings since they have dedicated tabs
        if(booking.bookingStatus != 'accepted' && booking.bookingStatus != 'ongoing') {
          dashboardRecentActivityList.add(booking);
        }
      }

      dashboardSubscriptionList=[];
      List<dynamic> subscriptionList = response.body['content'][4]['subscriptions'];
      for (var element in subscriptionList) {
        dashboardSubscriptionList.add(SubscriptionModelData.fromJson(element));
      }

      dashboardServicemanList = [];
      List<dynamic> servicemanList = response.body['content'][5]['serviceman_list'];
      for (var element in servicemanList) {
        {
        if(element['user']['is_active']==1){
          dashboardServicemanList.add(DashboardServicemanModel.fromJson(element));
        }
      }
      }
      dashboardCustomizedPostList = [];
      List<dynamic> customizedPost = response.body['content'][6]['customized_post'];
      for (var element in customizedPost) {
        dashboardCustomizedPostList.add(PostData.fromJson(element));
      }

      additionalInfoCount = AdditionalInfoCount.fromJson(response.body['content'][7]['additional_info_count']);
    }
    else{
      ApiChecker.checkApi(response);
    }

    // Fetch accepted and ongoing bookings from dedicated API
    await _fetchAcceptedBookings();
    await _fetchOngoingBookings();
    await Get.find<AdvertisementController>().getAdvertisementList('all', 1, reload: reload);

    // Auto-select tab based on available data
    if(dashboardAcceptedBookingList.isNotEmpty){
      tabController?.index = 0;
      _selectedTabIndex = 0;
      _showNormalBooking = false;
    } else if(dashboardRecentActivityList.isNotEmpty){
      tabController?.index = 1;
      _selectedTabIndex = 1;
      _showNormalBooking = true;
    } else if(dashboardOngoingBookingList.isNotEmpty){
      tabController?.index = 2;
      _selectedTabIndex = 2;
      _showNormalBooking = false;
    } else if(dashboardCustomizedPostList.isNotEmpty){
      tabController?.index = 3;
      _selectedTabIndex = 3;
      _showNormalBooking = false;
    }

    update();
  }

  Future<void> _fetchAcceptedBookings() async {
    dashboardAcceptedBookingList = [];
    try {
      Response acceptedResponse = await dashBoardRepo.getAcceptedBookings();
      if(acceptedResponse.statusCode == 200) {
        List<dynamic> acceptedList = acceptedResponse.body['content']['bookings']['data'];
        for (var element in acceptedList) {
          dashboardAcceptedBookingList.add(DashboardRecentActivityModel.fromJson(element));
        }
      }
    } catch(e) {
      if(kDebugMode) {
        print('Error fetching accepted bookings: $e');
      }
    }
  }

  Future<void> _fetchOngoingBookings() async {
    dashboardOngoingBookingList = [];
    try {
      Response ongoingResponse = await dashBoardRepo.getOngoingBookings();
      if(ongoingResponse.statusCode == 200) {
        List<dynamic> ongoingList = ongoingResponse.body['content']['bookings']['data'];
        for (var element in ongoingList) {
          dashboardOngoingBookingList.add(DashboardRecentActivityModel.fromJson(element));
        }
      }
    } catch(e) {
      if(kDebugMode) {
        print('Error fetching ongoing bookings: $e');
      }
    }
  }


  void removeSubscriptionItem(String id,{bool shouldUpdate = true}){
    dashboardSubscriptionList.removeWhere((element) => element.subCategoryId == id);
    if(shouldUpdate){
      update();
    }
  }


  void updateIndex (int index, {bool isUpdate = true}) {
    _paymentMethodIndex = index;
    if(isUpdate){
      update();
    }
  }


  void removeServiceman (String id , {bool isUpdate = true}){
    dashboardServicemanList.removeWhere((element) => element.id == id);
    if(isUpdate){
      update();
    }
  }

  void changeGraph(EarningType type, {bool shouldUpdate = true}) {
    _chartType = type;
    if(shouldUpdate) {
      update();
    }
  }

  void changeDashboardDropdownValue(String value, String displayValue, String type, {bool shouldUpdate = true}) {
    if(type == "Year") {
      _selectedYear = value;
      if(_chartType == EarningType.monthly) {
        getMonthlyBookingsDataForChart(_selectedYear, DateTime.now().month.toString());
      } else {
        getYearlyBookingsDataForChart(_selectedYear);
      }
    } else if(type == "Month") {
      _selectedMonth = displayValue;
      getMonthlyBookingsDataForChart(_selectedYear, value);
    }
    if(shouldUpdate) {
      update();
    }
  }

  Future<void> getMonthlyBookingsDataForChart(String year, String month) async {
    _monthlyChartList = [];
    Response response = await dashBoardRepo.getMonthlyDashBoardChartData(year, month);
    if(response.statusCode == 200) {
      List<dynamic>? earningStats = response.body['content']?[0]?['earning_stats'];
      if(earningStats != null && earningStats.isNotEmpty) {
        double maxValue = 0;
        for(int i = 0; i < earningStats.length; i++) {
          double value = double.tryParse(earningStats[i]['total_earning']?.toString() ?? '0') ?? 0;
          _monthlyChartList.add(FlSpot(i.toDouble(), value));
          if(value > maxValue) {
            maxValue = value;
          }
        }
        _mmM = maxValue > 0 ? maxValue * 1.2 : 100;
      } else {
        _initializeEmptyMonthlyChart(int.tryParse(month) ?? 1, int.tryParse(year) ?? DateTime.now().year);
      }
    } else {
      _initializeEmptyMonthlyChart(int.tryParse(month) ?? 1, int.tryParse(year) ?? DateTime.now().year);
    }
    update();
  }

  void _initializeEmptyMonthlyChart(int month, int year) {
    int daysInMonth = DateTime(year, month + 1, 0).day;
    _monthlyChartList = List.generate(daysInMonth, (index) => FlSpot(index.toDouble(), 0));
    _mmM = 100;
  }

  Future<void> getYearlyBookingsDataForChart(String year) async {
    _yearlyChartList = [];
    Response response = await dashBoardRepo.getYearlyDashBoardChartData(year);
    if(response.statusCode == 200) {
      List<dynamic>? earningStats = response.body['content']?[0]?['earning_stats'];
      if(earningStats != null && earningStats.isNotEmpty) {
        double maxValue = 0;
        for(int i = 0; i < earningStats.length && i < 12; i++) {
          double value = double.tryParse(earningStats[i]['total_earning']?.toString() ?? '0') ?? 0;
          _yearlyChartList.add(FlSpot((i + 1).toDouble(), value));
          if(value > maxValue) {
            maxValue = value;
          }
        }
        _mmY = maxValue > 0 ? maxValue * 1.2 : 100;
      } else {
        _initializeEmptyYearlyChart();
      }
    } else {
      _initializeEmptyYearlyChart();
    }
    update();
  }

  void _initializeEmptyYearlyChart() {
    _yearlyChartList = List.generate(12, (index) => FlSpot((index + 1).toDouble(), 0));
    _mmY = 100;
  }

}








