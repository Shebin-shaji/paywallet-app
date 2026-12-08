import 'package:paywallet_app/features/authentication/domain/entities/user.dart';
import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class VerifyOtp {
  const VerifyOtp(this._repository);
  final AuthRepository _repository;

  Future<User> call({required String phoneNumber, required String otp}) {
    return _repository.verifyOtp(phoneNumber: phoneNumber, otp: otp);
  }
}

