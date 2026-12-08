import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class CreateMpin {
  const CreateMpin(this._repository);
  final AuthRepository _repository;

  Future<void> call(String mpin) => _repository.createMpin(mpin);
}

