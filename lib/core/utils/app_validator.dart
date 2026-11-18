
class AppValidator {
  static String? validate({
    required String value,
    required ValidationType type,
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
      return "This field is required";
    }

    // Length validation (not for email)
    if (type != ValidationType.email) {
      if (min != null && value.length < min) {
        return "Must be at least $min characters";
      }

      if (max != null && value.length > max) {
        return "Must be less than $max characters";
      }
    }

    switch (type) {

      case ValidationType.email:
        if (!_isValidEmail(value)) {
          return "Invalid email address";
        }
        break;

      case ValidationType.password:
        if (!value.contains(RegExp(r'[A-Z]'))) {
          return "Must contain at least one capital letter";
        }
        if (!value.contains(RegExp(r'[0-9]'))) {
          return "Must contain at least one number";
        }
        break;

      case ValidationType.fullname:
        if (!nameRegex.hasMatch(value)) {
          return 'Enter a valid name';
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

enum ValidationType {
  fullname,
  email,
  password,
  
}