import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class ServicemanSetupController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  final ServicemanRepo servicemanRepo;

  ServicemanSetupController({required this.servicemanRepo});

  List<ServicemanModel>? _servicemanList;
  List<ServicemanModel>? get servicemanList => _servicemanList;

  List<ServicemanModel>? _searchServicemanList;
  List<ServicemanModel>? get searchServicemanList => _searchServicemanList;

  List<MultipartBody> _selectedIdentityImageList = [];
  List<MultipartBody> get selectedIdentityImageList => _selectedIdentityImageList;

  List<dynamic> _identificationImage = [];
  List<dynamic> get identificationImage => _identificationImage;

  XFile? _profileImage;
  String get profileImage => _profileImage?.path ?? _servicemanModel?.profileImage ?? '';
  XFile? get pickedProfileImage => _profileImage;

  bool isProfilePicValid = true;
  bool isIdentityTypeValid = true;
  bool isServicemanIdentityImageValid = true;

  ServicemanModel? _servicemanModel;
  ServicemanModel? get servicemanModel => _servicemanModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isDeleteLoading = false;
  bool get isDeleteLoading => _isDeleteLoading;

  int _selectedIdentityTypeIndex = 0;
  int get selectedIdentityTypeIndex => _selectedIdentityTypeIndex;

  int _selectedIndex = -1;
  int get selectedIndex => _selectedIndex;

  int? _currentServicemanIndex;
  int? get currentServicemanIndex => _currentServicemanIndex;

  bool _isFromBookingDetailsPage = false;
  bool get isFromBookingDetailsPage => _isFromBookingDetailsPage;

  ScrollController scrollController = ScrollController();

  TabController? controller;
  ServicemanTabControllerState servicemanTabControllerState =
      ServicemanTabControllerState.generalInfo;

  final GlobalKey<FormState> addServiceManGeneralInfoValidation =
      GlobalKey<FormState>();
  final GlobalKey<FormState> addServiceManAccountInfoValidation =
      GlobalKey<FormState>();

  final List<String> _identityTypeList = [
    'passport',
    'driving_licence',
    'nID',
    'trade_license'
  ];
  List<String> get identityTypeList => _identityTypeList;
  String get selectedIdentityType =>
      _identityTypeList[_selectedIdentityTypeIndex];

  String countryDialCode = Get.find<SplashController>()
          .configModel
          .content
          ?.countryCode ??
      '+880';

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController identityNumberController =
      TextEditingController();
  final TextEditingController searchController = TextEditingController();

  final FocusNode firstNameFocus = FocusNode();
  final FocusNode lastNameFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final FocusNode confirmPasswordFocus = FocusNode();
  final FocusNode identityNumberFocus = FocusNode();

  int _offset = 1;
  int get offset => _offset;

  int _pageSize = 1;
  int get pageSize => _pageSize;

  int _totalServiceman = 0;
  int get totalServiceman => _totalServiceman;

  @override
  void onInit() {
    super.onInit();
    controller = TabController(length: 2, vsync: this);
  }

  @override
  void onClose() {
    controller?.dispose();
    super.onClose();
  }

  void checkOtherValidationField() {
    isProfilePicValid = _profileImage != null || (_servicemanModel?.profileImage != null && _servicemanModel!.profileImage!.isNotEmpty);
    isIdentityTypeValid = true;
    isServicemanIdentityImageValid = _selectedIdentityImageList.isNotEmpty || _identificationImage.isNotEmpty;
    update();
  }

  void fromBookingDetailsPage(bool val) {
    _isFromBookingDetailsPage = val;
    update();
  }

  void updateIndex(int index) {
    _selectedIndex = index;
    update();
  }

  void updateTabControllerValue(ServicemanTabControllerState state) {
    servicemanTabControllerState = state;
    update();
  }

  void resetOtherValidationData() {
    _selectedIndex = -1;
    isProfilePicValid = true;
    isIdentityTypeValid = true;
    isServicemanIdentityImageValid = true;
    update();
  }

  void clearAllData() {
    resetValue();
    clearImageData();
    update();
  }

  void getSingleServicemanData({int? index, String? fromPage}) {
    if (index != null &&
        _servicemanList != null &&
        index < _servicemanList!.length) {
      _currentServicemanIndex = index;
      final sm = _servicemanList![index];
      firstNameController.text = sm.firstName ?? '';
      lastNameController.text = sm.lastName ?? '';
      phoneController.text = sm.phone ?? '';
      emailController.text = sm.email ?? '';
      identityNumberController.text = sm.identificationNumber ?? '';

      String? type = sm.identificationType;
      if (type != null && _identityTypeList.contains(type)) {
        _selectedIdentityTypeIndex = _identityTypeList.indexOf(type);
      }
    }
    update();
  }

  void pickIdentityImage(bool isRemove, {int? index}) async {
    if (isRemove) {
      _selectedIdentityImageList.removeAt(index!);
    } else {
      XFile? image = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          imageQuality: 70,
          maxHeight: 500,
          maxWidth: 500);

      if (image != null) {
        _selectedIdentityImageList.add(MultipartBody('identity_images[]', image));
      }
    }
    update();
  }

  void pickProfileImage(bool isRemove) async {
    if (isRemove) {
      _profileImage = null;
    } else {
      XFile? image = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          imageQuality: 70,
          maxHeight: 500,
          maxWidth: 500);

      if (image != null) {
        _profileImage = image;
      }
    }
    update();
  }

  void setIdentityTypeIndex(int index) {
    _selectedIdentityTypeIndex = index;
    update();
  }

  void clearImageData() {
    _profileImage = null;
    _selectedIdentityImageList = [];
    _identificationImage = [];
  }

  Future<void> addNewServiceman(ServicemanBody servicemanBody) async {
    _isLoading = true;
    update();
    Response? response = await servicemanRepo.addNewServiceman(
        servicemanBody, _profileImage, _selectedIdentityImageList);

    if (response != null && response.statusCode == 200) {
      clearImageData();
      Get.back();
      getAllServicemanList(1, reload: true);
      showCustomSnackBar('serviceman_added_successfully'.tr, type: ToasterMessageType.success);
    } else {
      showCustomSnackBar(response?.body['message'] ?? response?.statusText);
    }
    _isLoading = false;
    update();
  }

  Future<void> editServicemanInfoWithPassword(
      ServicemanBody servicemanBody, String servicemanId) async {
    _isLoading = true;
    update();
    Response? response = await servicemanRepo.editServicemanInfoWithPassword(
        servicemanBody, _profileImage, _selectedIdentityImageList.isNotEmpty ? _selectedIdentityImageList.first.file : null, servicemanId);

    if (response != null && response.statusCode == 200) {
      clearImageData();
      Get.back();
      getAllServicemanList(1, reload: true);
      showCustomSnackBar('serviceman_updated_successfully'.tr, type: ToasterMessageType.success);
    } else {
      showCustomSnackBar(response?.body['message'] ?? response?.statusText);
    }
    _isLoading = false;
    update();
  }

  Future<void> editServicemanInfoWithoutPassword(
      ServicemanBody servicemanBody, String servicemanId) async {
    _isLoading = true;
    update();
    Response? response = await servicemanRepo.editServicemanInfoWithoutPassword(
        servicemanBody, _profileImage, _selectedIdentityImageList, servicemanId);

    if (response != null && response.statusCode == 200) {
      clearImageData();
      Get.back();
      getAllServicemanList(1, reload: true);
      showCustomSnackBar('serviceman_updated_successfully'.tr, type: ToasterMessageType.success);
    } else {
      showCustomSnackBar(response?.body['message'] ?? response?.statusText);
    }
    _isLoading = false;
    update();
  }

  Future<void> assignServiceman(
      {String? bookingId, String? servicemanId, String? subBookingId, bool? reAssignServiceman}) async {
    _isLoading = true;
    update();
    Response response = await servicemanRepo.assignServiceman(
        bookingId: bookingId, subBookingId: subBookingId, servicemanId: servicemanId);
    if (response.statusCode == 200 &&
        response.body['response_code'] == 'default_200') {
      Get.back();
      final idToRefresh = bookingId ?? subBookingId;
      if (idToRefresh != null && idToRefresh.isNotEmpty) {
        Get.find<BookingDetailsController>().getBookingDetails(idToRefresh);
      }
      showCustomSnackBar('serviceman_assigned_successfully'.tr, type: ToasterMessageType.success);
    } else {
      showCustomSnackBar('something_went_wrong'.tr);
    }
    _isLoading = false;
    update();
  }

  Future<void> getAllServicemanList(int offset,
      {bool reload = false, String status = 'all'}) async {
    _offset = offset;
    if (reload || _servicemanList == null) {
      Response response =
          await servicemanRepo.getAllServicemanData(offset, status);
      if (response.statusCode == 200 &&
          response.body != null &&
          response.body is Map &&
          response.body['content'] != null) {
        List<dynamic> list = [];
        if (response.body['content'] is Map) {
          if (response.body['content']['data'] != null &&
              response.body['content']['data'] is List) {
            list = response.body['content']['data'];
            _pageSize = int.tryParse(response.body['content']['last_page'].toString()) ?? 1;
            _totalServiceman = int.tryParse(response.body['content']['total'].toString()) ?? list.length;
          }
        } else if (response.body['content'] is List) {
          list = response.body['content'];
        }

        if (_offset == 1) {
          _servicemanList = [];
        }
        for (var serviceman in list) {
          _servicemanList?.add(ServicemanModel.fromJson(serviceman));
        }
      } else {
        _servicemanList = [];
      }
    } else {
      if (offset != 1) {
        Response response =
            await servicemanRepo.getAllServicemanData(offset, status);
        if (response.statusCode == 200 && response.body['content'] != null) {
          List<dynamic> list = [];
          if (response.body['content'] is Map) {
            if (response.body['content']['data'] != null &&
                response.body['content']['data'] is List) {
              list = response.body['content']['data'];
              _pageSize = response.body['content']['last_page'] ?? 1;
              _totalServiceman =
                  response.body['content']['total'] ?? list.length;
            }
          } else if (response.body['content'] is List) {
            list = response.body['content'];
          }

          for (var serviceman in list) {
            _servicemanList?.add(ServicemanModel.fromJson(serviceman));
          }
        }
      }
    }
    update();
  }

  Future<void> getServicemanDetails(String id) async {
    Response response = await servicemanRepo.getServicemanDetails(id);
    if (response.statusCode == 200 && response.body['content'] != null) {
      _servicemanModel = ServicemanModel.fromJson(response.body['content']);
      setValue('');
    }
    update();
  }

  Future<void> changeServicemanStatus(
      int index, String servicemanId,
      {bool fromDetailsPage = false}) async {
    _isLoading = true;
    update();

    Response response =
        await servicemanRepo.changeServicemanStatus(servicemanId);
    if (response.statusCode == 200) {
      showCustomSnackBar('status_changed_successfully'.tr, type: ToasterMessageType.success);
      getAllServicemanList(1, reload: true);
    } else {
      showCustomSnackBar(response.body['message'] ?? response.statusText);
    }
    _isLoading = false;
    update();
  }

  Future<void> deleteServiceman(String servicemanId,
      {bool fromDetails = false}) async {
    _isDeleteLoading = true;
    update();

    Response response = await servicemanRepo.deleteServiceman(servicemanId);
    if (response.statusCode == 200) {
      showCustomSnackBar('serviceman_deleted_successfully'.tr, type: ToasterMessageType.success);
      _selectedIndex = -1;
      if (fromDetails) {
        Get.back();
      }
      getAllServicemanList(1, reload: true);
    } else {
      showCustomSnackBar(response.body['message'] ?? response.statusText);
    }
    _isDeleteLoading = false;
    update();
  }

  void searchServiceman(String searchVal) {
    _searchServicemanList = [];
    if (searchVal.isNotEmpty) {
      for (var serviceman in _servicemanList!) {
        final name = serviceman.firstName ?? '';
        final lastName = serviceman.lastName ?? '';
        final phone = serviceman.phone ?? '';

        if (name.toLowerCase().contains(searchVal.toLowerCase()) ||
            lastName.toLowerCase().contains(searchVal.toLowerCase()) ||
            phone.toLowerCase().contains(searchVal.toLowerCase())) {
          _searchServicemanList?.add(serviceman);
        }
      }
    } else {
      _searchServicemanList = null;
    }
    update();
  }

  void setValue(String val) {
    String? type = val;
    if (_identityTypeList.contains(type)) {
      _selectedIdentityTypeIndex = _identityTypeList.indexOf(type);
    } else {
      _selectedIdentityTypeIndex = 0;
    }
    update();
  }

  void resetValue() {
    firstNameController.clear();
    lastNameController.clear();
    phoneController.clear();
    emailController.clear();
    passController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    identityNumberController.clear();
    _selectedIdentityImageList = [];
    _identificationImage = [];
    _profileImage = null;
    _servicemanModel = null;
    _selectedIdentityTypeIndex = 0;
    _selectedIndex = -1;
  }
}