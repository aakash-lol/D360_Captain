import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/feature/category/view/category_screen.dart';
import 'package:d360captain/feature/payement_information/view/payment_information_screen.dart';
import 'package:showcaseview/showcaseview.dart';

class FirstTimeSetupScreen extends StatefulWidget {
  const FirstTimeSetupScreen({super.key});

  @override
  State<FirstTimeSetupScreen> createState() => _FirstTimeSetupScreenState();
}

class _FirstTimeSetupScreenState extends State<FirstTimeSetupScreen> {
  // 0 = show payment info, 1 = show service subscription, 2 = done
  int _step = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _proceedToNextStep());
  }

  Future<void> _proceedToNextStep() async {
    if (!mounted) return;

    try {
      if (_step == 0) {
        // Step 1: Payment Information — stay on this step until user taps Continue
        final result = await Get.to(() => const PaymentInformationScreen(fromSetup: true));
        if (!mounted) return;

        if (result == 'continue') {
          // User explicitly tapped the Continue button — advance
          setState(() => _step = 1);
          _proceedToNextStep();
        } else {
          // User pressed back — check server data to see if payment was added
          try {
            await Get.find<UserProfileController>().getProviderInfo(reload: true);
          } catch (_) {}
          if (!mounted) return;
          final tutorialData = Get.find<UserProfileController>()
              .providerModel?.content?.providerInfo?.tutorialData;
          final bool paymentDone =
              tutorialData?[AppConstants.paymentInfoTutorialKey]?.contains('1') ?? false;
          if (paymentDone) {
            setState(() => _step = 1);
          }
          _proceedToNextStep();
        }

      } else if (_step == 1) {
        // Step 2: Service Subscription — "Continue to Dashboard" button navigates
        // directly to dashboard (sets the flag itself), so we just await here.
        // If the user presses device back instead, mounted stays true and we fall
        // through to step 2 to complete setup normally.
        await Get.to(() => ShowCaseWidget(
              builder: (ctx) => AllServicesScreen(isTutorialActive: true, fromSetup: true),
            ));
        if (!mounted) return; // Direct navigation already handled by the button

        // Fallback: user pressed device back — complete setup from here
        setState(() => _step = 2);
        _proceedToNextStep();

      } else {
        // Both done — mark setup as complete and go to dashboard
        await Get.find<SharedPreferences>().setBool('initial_setup_done', true);
        Get.offAllNamed(RouteHelper.initial);
      }
    } catch (e) {
      // Surface any unexpected errors so the screen doesn't silently freeze
      if (mounted) {
        showCustomSnackBar('Something went wrong. Please try again.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
