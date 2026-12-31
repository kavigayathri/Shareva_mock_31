class AppValidators {
  AppValidators._();

  static String? fullName(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 2) {
      return 'Please enter your full name (at least 2 characters).';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty || !text.contains('@') || !text.contains('.')) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? phone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) {
      return 'Please enter a valid phone number (at least 10 digits).';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value != original) {
      return 'Passwords do not match.';
    }
    return null;
  }

  static String? toolName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter a tool name.';
    }
    return null;
  }

  static String? toolDescription(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 10) {
      return 'Please add a short description (at least 10 characters).';
    }
    return null;
  }

  static String? requiredLocation(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter a pickup location.';
    }
    return null;
  }
}
