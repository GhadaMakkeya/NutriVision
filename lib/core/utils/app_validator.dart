import 'package:nutrivision/generated/l10n.dart';

class AppValidator {
  static String? validate({
    required String value,
    required ValidationType type,
    required S strings,
    int? min,
    int? max,
    String? matchWith,
  }) {
    value = value.trim();
    final RegExp nameRegex = RegExp(
      r"^\p{L}+([-'']\p{L}+)*(?: \p{L}+([-'']\p{L}+)*)*$",
      unicode: true,
    );
    if (value.trim().isEmpty) {
      return strings.validationRequired;
    }

    // Length validation (not for email)
    if (type != ValidationType.email) {
      if (min != null && value.length < min) {
        return strings.validationMinLength(min);
      }

      if (max != null && value.length > max) {
        return strings.validationMaxLength(max);
      }
    }

    switch (type) {
      case ValidationType.email:
        if (!_isValidEmail(value)) {
          return strings.validationInvalidEmail;
        }
        break;

      case ValidationType.password:
        if (!value.contains(RegExp(r'[A-Z]'))) {
          return strings.validationCapitalLetter;
        }
        if (!value.contains(RegExp(r'[0-9]'))) {
          return strings.validationNumber;
        }
        break;

      case ValidationType.fullname:
        if (!nameRegex.hasMatch(value)) {
          return strings.validationValidName;
        }
    }

    return null;
  }

  static bool _isValidEmail(String value) {
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(value);
  }
}

enum ValidationType { fullname, email, password }
