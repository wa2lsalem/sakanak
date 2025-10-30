abstract class FormValidator {
  static String? emailValidator(value) {
    if (value == null ||
        value.isEmpty ||
        !value.contains('@') ||
        !value.contains('.')) {
      return 'Please enter your valid email';
    }
    return null;
  }

  static String? passwordValidator(value) {
    if (value == null || value.isEmpty || value.length < 6) {
      return 'Please enter your valid password';
    }
    return null;
  }

  static String? numberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }

    return null;
  }

  static String? generalValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'يرجي ادخل البيانات';
    }

    return null;
  }
}
