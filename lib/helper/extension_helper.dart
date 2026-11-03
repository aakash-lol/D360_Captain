import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

extension ContextInfo on BuildContext {
  ThemeData get theme => Theme.of(this);
  CustomThemeColors get customThemeColors =>
      theme.extension<CustomThemeColors>() ?? CustomThemeColors.light();
}

extension StringFormattingExtension on String {
  /// Translates key and formats into clean human-readable Title Case.
  /// Converts 'total_booking_amount' -> 'Total Booking Amount'
  /// Converts 'mySubscription' -> 'My Subscription'
  String get trTitle {
    final translated = tr;
    return translated.toCleanTitle();
  }

  /// Converts snake_case, camelCase, or raw keys into clean Title Case words.
  /// Also sanitizes technical keys and debug text into professional copy.
  String toCleanTitle() {
    if (isEmpty) return this;

    // Filter out raw Dart object strings or debug placeholders
    if (startsWith('Instance of') || this == 'null' || this == 'null null') {
      return '';
    }

    // Common technical dictionary map for user-facing copy
    const dictionary = {
      'provider-admin': 'Provider Admin',
      'provider_admin': 'Provider Admin',
      'all_time': 'All Time',
      'custom_date': 'Custom Date',
      'by_category': 'By Category',
      'this_month': 'This Month',
      'this_week': 'This Week',
      'this_year': 'This Year',
      'booking_details': 'Booking Details',
      'booking_status': 'Booking Status',
      'payment_status': 'Payment Status',
      'booking_date': 'Booking Date',
      'scheduled_date': 'Scheduled Date',
      'service_location': 'Service Location',
      'customer_location': 'Customer Location',
      'provider_location': 'Provider Location',
      'service_address': 'Service Address',
      'booking_summary': 'Booking Summary',
      'service_info': 'Service Details',
      'subtotal_vat_ex': 'Subtotal (Excl. Tax)',
      'service_discount': 'Service Discount',
      'coupon_discount': 'Coupon Discount',
      'campaign_discount': 'Campaign Discount',
      'referral_discount': 'Referral Discount',
      'service_tax': 'Service Tax / VAT',
      'grand_total': 'Grand Total',
      'due_amount': 'Amount Due',
      'paid_amount': 'Amount Paid',
      'customer_info': 'Customer Details',
      'serviceman_info': 'Serviceman Details',
      'cash_after_service': 'Cash After Service',
      'digital': 'Digital Payment',
      'offline_payment': 'Offline Payment',
      'wallet_payment': 'Wallet Payment',
      'via_wallet': 'Via Wallet',
      'paid_by': 'Paid By',
      'edit_booking': 'Edit Booking',
      'invoice': 'Download Invoice',
      'get_directions': 'Get Directions',
      'directions': 'Get Directions',
      'welcome_back': 'Welcome Back!',
      'sign_in_to_manage_your_bookings': 'Sign in to manage your bookings',
      'login_with_otp': 'Sign In with OTP',
      'sign_in_with_email_or_phone': 'Sign in with Email or Password',
      'do_not_have_an_account': "Don't have an account?",
      'register_here': 'Register Here',
      'basic_information': 'Basic Information',
      'provider_registration': 'Provider Registration',
    };

    final lower = toLowerCase().trim();
    if (dictionary.containsKey(lower)) {
      return dictionary[lower]!;
    }

    // Replace underscores, dashes with space
    String text = replaceAll('_', ' ').replaceAll('-', ' ');

    // Separate camelCase words
    text = text.replaceAllMapped(
      RegExp(r'(?<=[a-z])(?=[A-Z])'),
      (Match m) => ' ',
    );

    // Capitalize each word
    final words = text.split(' ');
    final capitalized = words.map((w) {
      if (w.isEmpty) return '';
      if (w.toLowerCase() == '&') return '&';
      return w[0].toUpperCase() + w.substring(1).toLowerCase();
    });

    return capitalized.join(' ').trim();
  }
}