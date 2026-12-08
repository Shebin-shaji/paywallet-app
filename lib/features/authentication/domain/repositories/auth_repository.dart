import 'package:paywallet_app/features/authentication/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<void> sendOtp(String phoneNumber);
  Future<User> verifyOtp({required String phoneNumber, required String otp});
  Future<void> createMpin(String mpin);
  Future<bool> verifyMpin(String mpin);
  Future<bool> authenticateBiometric();
}

