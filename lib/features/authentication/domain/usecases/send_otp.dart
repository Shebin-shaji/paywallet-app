import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class SendOtp {
  const SendOtp(this._repository);
  final AuthRepository _repository;

  Future<void> call(String phoneNumber) => _repository.sendOtp(phoneNumber);
}

