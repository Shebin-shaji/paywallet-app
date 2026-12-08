import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class AuthenticateBiometric {
  const AuthenticateBiometric(this._repository);
  final AuthRepository _repository;

  Future<bool> call() => _repository.authenticateBiometric();
}

