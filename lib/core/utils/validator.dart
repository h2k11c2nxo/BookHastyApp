import 'package:advance/core/constants/constants.dart';
import 'package:easy_localization/easy_localization.dart';

class Validator {
  Validator._();

  static String? confirmPassword(String? pass, String? confirm) {
    if (confirm?.isEmpty == true) return null;
    if (pass != confirm) return 'Mật khẩu không trùng khớp';
    return null;
  }

  // static String? validatePhoneNumber(String? value) {
  //   validateEmpty(text: value, name: LocaleKeys.phone);
  //
  //   value = value?.trim().replaceAll(RegExp(r'\s+'), '');
  //
  //   if (!value!.startsWith('0') && !value.startsWith('+84')) {
  //     return "Số điện thoại không đúng định dạng";
  //   }
  //
  //   if (!value.isValidPhone()) {
  //     return "Số điện thoại không đúng định dạng";
  //   }
  //
  //   return null;
  // }

  static String? validatePasswordLogin(String? pass) {
    if (pass == null || pass.isEmpty) {
      return 'Password cannot be empty';
    }

    if (pass.length < Constants.passwordMinLength) {
      return 'Password must be at least 8 characters long';
    }

    if (!RegExp(r'[0-9]').hasMatch(pass)) {
      return 'Password must contain at least one number';
    }

    return null;
  }

  // static String? validateEmpty({String? text, required String name}) {
  //   if (text == null) return null;
  //   if (text.isEmpty) {
  //     return LocaleKeys.field_required.tr(namedArgs: {'field': name});
  //   }
  //   return null;
  // }
}
