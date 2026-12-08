abstract final class ApiConstants {
  static const String baseUrl = 'https://api.paywallet.example.com/v1';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String createMpin = '/auth/mpin/create';
  static const String verifyMpin = '/auth/mpin/verify';
  static const String walletBalance = '/wallet/balance';
  static const String transactions = '/transactions';
  static const String addMoney = '/wallet/add-money';
  static const String sendMoney = '/wallet/send-money';
}

