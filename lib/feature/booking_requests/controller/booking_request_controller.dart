import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class BookingRequestController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {

  final BookingRequestRepo bookingRequestRepo;

  BookingRequestController({required this.bookingRequestRepo});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int _selectedIndex = 0;
  int get currentIndex => _selectedIndex;

  int _apiHitCount = 0;

  int? _pageSize;
  int _offset = 1;

  int get offset => _offset;
  int? get pageSize => _pageSize;

  List<BookingRequestModel>? _bookingRequestList;
  List<BookingRequestModel>? get bookingRequestList => _bookingRequestList;

  ServiceType selectedServiceType = ServiceType.all;

  BookingCount? _bookingCount;
  BookingCount? get bookingCount => _bookingCount;

  AutoScrollController? menuScrollController;
  TabController? tabController;

  List<String> bookingRequestStatusList = [
    "all",
    "pending",
    "accepted",
    "ongoing",
    "completed",
    "canceled",
  ];

  String get bookingStatus =>
      bookingRequestStatusList[_selectedIndex];

  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(
      vsync: this,
      length: bookingRequestStatusList.length,
    );

    scrollController.addListener(() {
      if (!scrollController.hasClients) {
        return;
      }

      if (scrollController.position.maxScrollExtent ==
          scrollController.position.pixels) {

        // Prevent pagination before the first API response
        if (_pageSize != null && _offset < _pageSize!) {
          getBookingRequestList(
            bookingRequestStatusList[_selectedIndex],
            _offset + 1,
            paginationLoading: true,
          );
        }
      }
    });

    // Load booking requests immediately.
    getBookingRequestList(
      bookingRequestStatusList[_selectedIndex],
      1,
      isFirst: true,
    );
  }

  Future<void> getBookingRequestList(
    String requestType,
    int offset, {
    bool reload = false,
    int index = 0,
    bool isFirst = false,
    bool paginationLoading = false,
  }) async {

    // Prevent duplicate API calls
    if (_isLoading && paginationLoading) {
      return;
    }

    _offset = offset;

    _apiHitCount++;

    if (reload || offset == 1) {
      _bookingRequestList = [];
      _pageSize = null;
      _offset = 1;
    }

    if (paginationLoading) {
      _isLoading = true;
    }

    if (!isFirst) {
      update();
    }

    try {
      print("==========================================");
      print("BOOKING REQUEST API");
      print("Request Type : $requestType");
      print("Offset       : $_offset");
      print("Service Type : ${selectedServiceType.name}");
      print("==========================================");

      Response response =
          await bookingRequestRepo.getBookingRequestData(
        requestType.toLowerCase(),
        _offset,
        selectedServiceType,
      );

      print("========== BOOKING REQUEST RESPONSE ==========");
      print("Status Code: ${response.statusCode}");
      print("Response Body:");
      print(response.body);
      print("===============================================");

      if (response.statusCode == 200) {

        final content = response.body['content'];

        if (content == null) {
          print("BOOKING REQUEST ERROR: content is null");

          _bookingRequestList ??= [];
          _pageSize = 1;
        } else {

          // Booking count
          if (content['bookings_count'] != null) {
            _bookingCount = BookingCount.fromJson(
              content['bookings_count'],
            );
          }

          final bookings = content['bookings'];

          if (bookings == null) {
            print("BOOKING REQUEST ERROR: bookings is null");

            _bookingRequestList ??= [];
            _pageSize = 1;
          } else {

            final List<dynamic> bookingList =
                bookings['data'] ?? [];

            print(
              "BOOKING REQUESTS RECEIVED: ${bookingList.length}",
            );

            if (_offset == 1) {
              _bookingRequestList = [];

              for (var bookingRequest in bookingList) {
                _bookingRequestList!.add(
                  BookingRequestModel.fromJson(
                    bookingRequest,
                  ),
                );
              }
            } else {

              _bookingRequestList ??= [];

              for (var bookingRequest in bookingList) {

                final newBooking =
                    BookingRequestModel.fromJson(
                  bookingRequest,
                );

                // Prevent duplicate booking IDs
                final alreadyExists =
                    _bookingRequestList!.any(
                  (item) => item.id == newBooking.id,
                );

                if (!alreadyExists) {
                  _bookingRequestList!.add(newBooking);
                }
              }
            }

            _pageSize =
                bookings['last_page'] ?? 1;

            print(
              "TOTAL PAGES: $_pageSize",
            );

            print(
              "TOTAL BOOKINGS IN CONTROLLER: "
              "${_bookingRequestList?.length ?? 0}",
            );
          }
        }
      } else {
        print(
          "BOOKING REQUEST API FAILED: "
          "${response.statusCode}",
        );

        ApiChecker.checkApi(response);
      }
    } catch (e, stackTrace) {

      print("========== BOOKING REQUEST EXCEPTION ==========");
      print(e);
      print(stackTrace);
      print("===============================================");

      _bookingRequestList ??= [];
      _pageSize = 1;
    }

    _apiHitCount--;

    _isLoading = false;

    if (_apiHitCount == 0) {
      update();
    }
  }

  void updateBookingRequestIndex(int index) {

    if (index < 0 ||
        index >= bookingRequestStatusList.length) {
      return;
    }

    _selectedIndex = index;

    tabController?.index = index;

    // Reset old data immediately when switching tabs
    _bookingRequestList = [];
    _offset = 1;
    _pageSize = null;

    update();

    // Load selected status
    getBookingRequestList(
      bookingRequestStatusList[index],
      1,
      reload: true,
    );
  }

  void removeBookingItemFromList(
    String bookingId, {
    bool shouldUpdate = false,
    required String bookingStatus,
  }) {

    if (bookingRequestStatusList[currentIndex] != "all") {
      _bookingRequestList?.removeWhere(
        (element) => element.id == bookingId,
      );
    }

    if (shouldUpdate) {
      update();
    }
  }

  void updateSelectedServiceType({
    ServiceType? type,
  }) {

    if (type != null) {

      selectedServiceType = type;

      _bookingRequestList = [];
      _offset = 1;
      _pageSize = null;

      update();

      getBookingRequestList(
        bookingStatus,
        1,
        reload: true,
      );

    } else {
      selectedServiceType = ServiceType.all;
    }
  }

  List<PopupMenuModel> getPopupMenuList({
    String status = "",
    bool isRepeatBooking = false,
    RepeatBooking? ongoingRepeatBooking,
  }) {

    if (status == "pending") {
      return [
        PopupMenuModel(
          title: "booking_details",
          icon: Icons.remove_red_eye_sharp,
        ),
        PopupMenuModel(
          title: "accept",
          icon: Icons.check,
        ),
        PopupMenuModel(
          title: "ignore",
          icon: Icons.close,
        ),
      ];
    }

    else if (status == "accepted" || status == "ongoing") {
      return [
        PopupMenuModel(
          title: isRepeatBooking
              ? "full_booking_details"
              : "booking_details",
          icon: Icons.remove_red_eye_sharp,
        ),

        if (isRepeatBooking && ongoingRepeatBooking != null)
          PopupMenuModel(
            title: ongoingRepeatBooking.bookingStatus == "ongoing"
                ? "ongoing_booking_details"
                : "upcoming_booking_details",
            icon: Icons.remove_red_eye_sharp,
          ),

        PopupMenuModel(
          title: isRepeatBooking
              ? "download_full_invoice"
              : "download_invoice",
          icon: Icons.file_download_outlined,
        ),

        if (isRepeatBooking && ongoingRepeatBooking != null)
          PopupMenuModel(
            title: ongoingRepeatBooking.bookingStatus == "ongoing"
                ? "download_ongoing_invoice"
                : "download_upcoming_invoice",
            icon: Icons.file_download_outlined,
          ),
      ];
    }

    else if (status == "completed" || status == "canceled") {
      return [
        PopupMenuModel(
          title: isRepeatBooking
              ? "full_booking_details"
              : "booking_details",
          icon: Icons.remove_red_eye_sharp,
        ),
        PopupMenuModel(
          title: isRepeatBooking
              ? "download_full_invoice"
              : "download_invoice",
          icon: Icons.file_download_outlined,
        ),
      ];
    }

    return [];
  }

  @override
  void onClose() {
    scrollController.dispose();
    tabController?.dispose();
    super.onClose();
  }
}