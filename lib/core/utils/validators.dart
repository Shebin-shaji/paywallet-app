abstract final class Validators {
  static String? phoneNumber(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter a phone number';
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) return 'Enter a valid phone number';
    return null;
  }

  static String? otp(String? value, {int length = 6}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length != length) return 'Please enter the $length-digit OTP';
    return null;
  }

  static String? mpin(String? value, {int length = 4}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length != length) return 'Please enter a $length-digit MPIN';
    return null;
  }

  static String? amount(String? value) {
    final parsed = double.tryParse(value?.trim() ?? '');
    if (parsed == null || parsed <= 0) return 'Enter a valid amount';
    return null;
  }
}

