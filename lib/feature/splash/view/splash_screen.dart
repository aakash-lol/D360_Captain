import 'package:d360captain/helper/play_store_update_helper.dart';
import 'package:d360captain/helper/version.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class SplashScreen extends StatefulWidget {
  final NotificationBody? body;

  const SplashScreen({super.key, required this.body});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey();

  StreamSubscription<List<ConnectivityResult>>? _onConnectivityChanged;

  double opacity = 0.5;

  @override
  void initState() {
    super.initState();

    bool firstTime = true;

    _onConnectivityChanged = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> result,
    ) {
      if (!firstTime) {
        final bool isNotConnected = result.contains(ConnectivityResult.none);

        if (isNotConnected) {
          ScaffoldMessenger.of(Get.context!).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 6000),
              content: Text('no_connection'.tr, textAlign: TextAlign.center),
            ),
          );
        } else {
          ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

          ScaffoldMessenger.of(Get.context!).showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
              content: Text('connected'.tr, textAlign: TextAlign.center),
            ),
          );

          _route();
        }
      }

      firstTime = false;
    });

    Get.find<SplashController>().initSharedData();

    _route();
  }

  @override
  void dispose() {
    _onConnectivityChanged?.cancel();
    super.dispose();
  }

  // ============================================================
  // ROUTE
  // ============================================================

  Future<void> _route() async {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      setState(() {
        opacity = 1;
      });
    });

    Get.find<SplashController>().getConfigData().then((isSuccess) async {
      if (isSuccess) {
        // Check Play Store for a new version.
        await PlayStoreUpdateHelper.checkForUpdateOnLaunch();

        Timer(const Duration(seconds: 1), () async {
          if (_checkAvailableUpdate()) {
            Get.offNamed(RouteHelper.getUpdateRoute(true));
          } else if (_checkMaintenanceModeActive() &&
              !AppConstants.avoidMaintenanceMode) {
            Get.offAllNamed(RouteHelper.getMaintenanceRoute());

            Get.find<AuthController>().unsubscribeToken();
          } else {
            PriceConverter.getCurrency();

            if (widget.body != null) {
              _notificationRoute();
            } else {
              if (Get.find<AuthController>().isLoggedIn()) {
                Get.find<AuthController>().updateToken();

                Get.find<UserProfileController>().getProviderInfo().then((
                  value,
                ) {
                  Get.offNamed(RouteHelper.getInitialRoute());
                });
              } else {
                if (Get.find<SplashController>().showInitialLanguageScreen()) {
                  Get.toNamed(RouteHelper.getLanguageScreenRoute());
                } else {
                  Get.offNamed(RouteHelper.getSignInRoute("LogIn"));
                }
              }
            }
          }
        });
      } else {
        Timer(const Duration(seconds: 1), () {
          if (Get.find<AuthController>().isLoggedIn()) {
            Get.offNamed(RouteHelper.getInitialRoute());
          } else {
            if (Get.find<SplashController>().showInitialLanguageScreen()) {
              Get.toNamed(RouteHelper.getLanguageScreenRoute());
            } else {
              Get.offNamed(RouteHelper.getSignInRoute("LogIn"));
            }
          }
        });
      }
    });
  }

  // ============================================================
  // SERVER VERSION UPDATE CHECK
  // ============================================================

  bool _checkAvailableUpdate() {
    try {
      final ConfigModel configModel = Get.find<SplashController>().configModel;

      final localVersion = Version.parse(AppConstants.appVersion);

      final minVer = GetPlatform.isAndroid
          ? configModel.content?.minimumVersion?.minVersionForAndroid
          : configModel.content?.minimumVersion?.minVersionForIos;

      if (minVer == null || minVer.isEmpty) {
        return false;
      }

      final serverVersion = Version.parse(minVer);

      return localVersion.compareTo(serverVersion) == -1;
    } catch (e) {
      return false;
    }
  }

  // ============================================================
  // MAINTENANCE MODE
  // ============================================================

  bool _checkMaintenanceModeActive() {
    final ConfigModel configModel = Get.find<SplashController>().configModel;

    return configModel.content?.maintenanceMode?.maintenanceStatus == 1 &&
        configModel
                .content
                ?.maintenanceMode
                ?.selectedMaintenanceSystem
                ?.providerApp ==
            1;
  }

  // ============================================================
  // NOTIFICATION ROUTING
  // ============================================================

  void _notificationRoute() {
    Get.find<UserProfileController>().getProviderInfo().then((value) {
      final String notificationType = widget.body?.notificationType ?? "";

      switch (notificationType) {
        case "chatting":
          {
            Get.offNamed(
              RouteHelper.getInboxScreenRoute(
                fromNotification: "fromNotification",
              ),
            );
          }
          break;

        case "booking":
          {
            if (widget.body!.bookingId != null &&
                widget.body!.bookingId != "") {
              if (widget.body!.bookingType == "repeat" &&
                  widget.body!.repeatBookingType == "single") {
                Get.toNamed(
                  RouteHelper.getBookingDetailsRoute(
                    subBookingId: widget.body!.bookingId,
                    fromPage: "fromNotification",
                  ),
                );
              } else if (widget.body!.bookingType == "repeat" &&
                  widget.body!.repeatBookingType != "single") {
                Get.toNamed(
                  RouteHelper.getRepeatBookingDetailsRoute(
                    bookingId: widget.body!.bookingId,
                    fromPage: "fromNotification",
                  ),
                );
              } else {
                Get.toNamed(
                  RouteHelper.getBookingDetailsRoute(
                    bookingId: widget.body!.bookingId,
                    fromPage: "fromNotification",
                  ),
                );
              }
            } else {
              Get.offNamed(RouteHelper.getInitialRoute());
            }
          }
          break;

        case "bidding":
          {
            if (widget.body!.postId != null && widget.body!.postId != "") {
              Get.offAll(() => const CustomerRequestListScreen());
            } else {
              Get.offNamed(RouteHelper.getInitialRoute());
            }
          }
          break;

        case "privacy_policy":
          {
            Get.toNamed(RouteHelper.getHtmlRoute(HtmlType.privacyPolicy.value));
          }
          break;

        case "terms_and_conditions":
          {
            Get.toNamed(
              RouteHelper.getHtmlRoute(HtmlType.termsAndCondition.value),
            );
          }
          break;

        case "suspend":
          {
            Get.offAllNamed(RouteHelper.getInitialRoute());
          }
          break;

        case "withdraw":
          {
            Get.toNamed(
              RouteHelper.getTransactionListRoute(fromPage: "fromNotification"),
            );
          }
          break;

        case "admin_pay":
          {
            Get.offAllNamed(RouteHelper.getInitialRoute());
          }
          break;

        case "maintenance":
          {
            Get.offAllNamed(RouteHelper.getInitialRoute());
          }
          break;

        case "advertisement":
          {
            Get.toNamed(
              RouteHelper.getAdvertisementDetailsScreen(
                advertisementId: widget.body?.advertisementId,
                fromNotification: "fromNotification",
              ),
            );
          }
          break;

        default:
          {
            Get.toNamed(
              RouteHelper.getNotificationRoute(fromPage: "notification"),
            );
          }
          break;
      }
    });
  }

  // ============================================================
  // UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;

    final Color backgroundColor = Theme.of(context).colorScheme.surface;

    final Color primaryText = isDark ? Colors.white : D360Colors.ucBlack;

    return Scaffold(
      backgroundColor: backgroundColor,
      key: _globalKey,
      body: GetBuilder<SplashController>(
        builder: (splashController) {
          return AnimatedOpacity(
            opacity: opacity,
            duration: const Duration(milliseconds: 500),
            child: Center(
              child: splashController.hasConnection
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // --------------------------------------------------
                        // LOGO
                        // --------------------------------------------------
                        Container(
                          width: 190,
                          height: 190,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: D360Colors.ucAccent.withValues(
                                  alpha: 0.14,
                                ),
                                blurRadius: 55,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/captainlogoo.png',
                            width: 170,
                            height: 170,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // --------------------------------------------------
                        // APP NAME
                        // --------------------------------------------------
                        Text(
                          'D360 CAPTAIN',
                          textAlign: TextAlign.center,
                          style: robotoBold.copyWith(
                            fontSize: 26,
                            color: primaryText,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2.2,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // --------------------------------------------------
                        // PARTNER APP BADGE
                        // --------------------------------------------------
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: D360Colors.ucAccent.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: D360Colors.ucAccent.withValues(
                                alpha: 0.20,
                              ),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'PARTNER APP',
                            style: ucCaption.copyWith(
                              fontSize: 11,
                              color: D360Colors.ucAccent,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2.2,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // --------------------------------------------------
                        // LOADING INDICATOR
                        // --------------------------------------------------
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              D360Colors.ucAccent.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                      ],
                    )
                  : NoInternetScreen(child: SplashScreen(body: widget.body)),
            ),
          );
        },
      ),
    );
  }
}
