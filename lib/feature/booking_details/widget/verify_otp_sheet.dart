import 'package:d360captain/utils/core_export.dart';
import 'package:get/get.dart';

/// Renamed from OtpVerificationBottomSheet → CompletionCodeBottomSheet
/// Tasks 1–4: Simplified to Completion Code only (no resend, no image upload).
class CompletionCodeBottomSheet extends StatefulWidget {
  final String? bookingId;
  final bool isSubBooking;
  const CompletionCodeBottomSheet({super.key, this.bookingId, required this.isSubBooking});

  @override
  State<CompletionCodeBottomSheet> createState() => _CompletionCodeBottomSheetState();
}

class _CompletionCodeBottomSheetState extends State<CompletionCodeBottomSheet>
    with SingleTickerProviderStateMixin {

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    Get.find<BookingDetailsController>().setOtp('');

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic));

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color primary = Theme.of(context).primaryColor;
    final Color cardBg = Theme.of(context).cardColor;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: GetBuilder<BookingDetailsController>(builder: (ctrl) {
            return SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 28,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Drag handle
                  Container(
                    height: 4,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.15)
                          : Colors.black.withValues(alpha: 0.12),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Icon badge
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: primary.withValues(alpha: 0.10),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.lock_open_rounded,
                        color: primary,
                        size: 34,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Title
                  Text(
                    'Completion Code Verification',
                    style: robotoBold.copyWith(
                      fontSize: 20,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      letterSpacing: -0.3,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 10),

                  // Helper text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      'Ask the customer to share their Completion Code after the service has been completed.',
                      style: robotoRegular.copyWith(
                        fontSize: 13,
                        color: Theme.of(context).hintColor,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // PIN input field
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: ctrl.isWrongOtpSubmitted
                          ? Theme.of(context).colorScheme.error.withValues(alpha: 0.06)
                          : primary.withValues(alpha: 0.05),
                      border: Border.all(
                        color: ctrl.isWrongOtpSubmitted
                            ? Theme.of(context).colorScheme.error.withValues(alpha: 0.4)
                            : primary.withValues(alpha: 0.15),
                        width: 1.2,
                      ),
                    ),
                    child: PinCodeTextField(
                      length: 6,
                      appContext: context,
                      keyboardType: TextInputType.number,
                      animationType: AnimationType.scale,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        fieldHeight: 52,
                        fieldWidth: 42,
                        borderWidth: 1.5,
                        borderRadius: BorderRadius.circular(10),
                        selectedColor: ctrl.isWrongOtpSubmitted
                            ? Theme.of(context).colorScheme.error
                            : primary,
                        selectedFillColor: cardBg,
                        inactiveFillColor: isDark
                            ? Colors.white.withValues(alpha: 0.05)
                            : Colors.black.withValues(alpha: 0.02),
                        inactiveColor: isDark
                            ? Colors.white.withValues(alpha: 0.12)
                            : Colors.black.withValues(alpha: 0.12),
                        activeColor: ctrl.isWrongOtpSubmitted
                            ? Theme.of(context).colorScheme.error
                            : primary.withValues(alpha: 0.8),
                        activeFillColor: cardBg,
                      ),
                      animationDuration: const Duration(milliseconds: 200),
                      backgroundColor: Colors.transparent,
                      enableActiveFill: true,
                      onChanged: (String text) => ctrl.setOtp(text),
                      beforeTextPaste: (text) => true,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Error / hint message
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: ctrl.isWrongOtpSubmitted
                        ? Row(
                            key: const ValueKey('error'),
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline_rounded,
                                size: 15,
                                color: Theme.of(context).colorScheme.error,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Invalid Completion Code. Please try again.',
                                style: robotoRegular.copyWith(
                                  fontSize: 12.5,
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(key: ValueKey('empty'), height: 4),
                  ),

                  const SizedBox(height: 28),

                  // Verify button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: AnimatedOpacity(
                      opacity: ctrl.otp.length == 6 ? 1.0 : 0.5,
                      duration: const Duration(milliseconds: 200),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: ctrl.otp.length == 6 ? 3 : 0,
                          shadowColor: primary.withValues(alpha: 0.4),
                        ),
                        onPressed: ctrl.otp.length != 6 || ctrl.isStatusUpdateLoading
                            ? null
                            : () async {
                                ctrl.resetWrongOtpValue();
                                await ctrl.changeBookingStatus(
                                  widget.bookingId ?? '',
                                  bookingStatus: 'completed',
                                  isBack: true,
                                  isSubBooking: widget.isSubBooking,
                                );
                              },
                        child: ctrl.isStatusUpdateLoading
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.verified_rounded, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Verify Completion Code',
                                    style: robotoMedium.copyWith(
                                      fontSize: 15,
                                      color: Colors.white,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Dismiss hint
                  Text(
                    'You can dismiss this dialog and try again later.',
                    style: robotoRegular.copyWith(
                      fontSize: 11.5,
                      color: Theme.of(context).hintColor.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Backward-compatibility alias so any existing reference to
/// OtpVerificationBottomSheet still compiles without changes.
typedef OtpVerificationBottomSheet = CompletionCodeBottomSheet;
