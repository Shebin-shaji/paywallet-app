import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class VerifyMpin {
  const VerifyMpin(this._repository);
  final AuthRepository _repository;

  Future<bool> call(String mpin) => _repository.verifyMpin(mpin);
}

