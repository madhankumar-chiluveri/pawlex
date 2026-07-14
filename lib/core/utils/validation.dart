class ValidationUtils {
  /// Email validation regex
  static final RegExp _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  /// Validate email format
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validate password strength
  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
  }

  /// Validate user full name
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  /// Validate mobile number format
  static String? validateMobileNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    // Remove any spaces, hyphens, plus signs
    final cleanValue = value.replaceAll(RegExp(r'[\s\-\+]'), '');
    if (cleanValue.length < 10 || cleanValue.length > 12) {
      return 'Mobile number must be 10-12 digits';
    }
    if (!RegExp(r'^\d+$').hasMatch(cleanValue)) {
      return 'Mobile number must contain only digits';
    }
    return null;
  }
}
