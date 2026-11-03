import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class ValidationHelper {

  static String getValidPhone(String number, {bool withCountryCode = false}) {
    String cleanNumber = number.trim().replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.isEmpty) return "";

    try {
      if (!cleanNumber.startsWith('+')) {
        String defaultCountry = 'IN';
        try {
          defaultCountry = Get.find<SplashController>().configModel.content?.countryCode ?? 'IN';
        } catch (_) {}

        IsoCode iso = IsoCode.values.firstWhere(
          (code) => code.name.toUpperCase() == defaultCountry.toUpperCase(),
          orElse: () => IsoCode.IN,
        );

        PhoneNumber phoneNumber = PhoneNumber.parse(cleanNumber, callerCountry: iso);
        if (phoneNumber.isValid(type: PhoneNumberType.mobile)) {
          return withCountryCode ? "+${phoneNumber.countryCode}${phoneNumber.nsn}" : phoneNumber.nsn.toString();
        }
      }

      PhoneNumber phoneNumber = PhoneNumber.parse(cleanNumber);
      if (phoneNumber.isValid(type: PhoneNumberType.mobile)) {
        return withCountryCode ? "+${phoneNumber.countryCode}${phoneNumber.nsn}" : phoneNumber.nsn.toString();
      }
    } catch (_) {}

    // Fallback for Indian 10-digit / 12-digit mobile numbers
    String digitsOnly = cleanNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (digitsOnly.length == 10 && RegExp(r'^[6-9]').hasMatch(digitsOnly)) {
      return withCountryCode ? "+91$digitsOnly" : digitsOnly;
    } else if (digitsOnly.length == 12 && digitsOnly.startsWith('91')) {
      String nsn = digitsOnly.substring(2);
      if (nsn.length == 10 && RegExp(r'^[6-9]').hasMatch(nsn)) {
        return withCountryCode ? "+91$nsn" : nsn;
      }
    }

    return "";
  }

  static String getCountryCode(String number, {bool withCountryCode = false}) {
    String cleanNumber = number.trim().replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.isEmpty) return "";

    try {
      PhoneNumber phoneNumber = PhoneNumber.parse(cleanNumber);
      if (phoneNumber.isValid(type: PhoneNumberType.mobile)) {
        return "+${phoneNumber.countryCode}";
      }
    } catch (_) {}

    String digitsOnly = cleanNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (digitsOnly.length == 10 && RegExp(r'^[6-9]').hasMatch(digitsOnly)) {
      return "+91";
    } else if (digitsOnly.length == 12 && digitsOnly.startsWith('91')) {
      return "+91";
    }

    return "";
  }

  static String getValidCountryCode(String number, {bool withCountryCode = false}) {
    return getCountryCode(number, withCountryCode: withCountryCode);
  }
}
