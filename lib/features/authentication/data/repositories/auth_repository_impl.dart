import 'package:paywallet_app/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:paywallet_app/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:paywallet_app/features/authentication/domain/entities/user.dart';
import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required this._remoteDataSource,
    required this._localDataSource,
  });

  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  @override
  Future<void> sendOtp(String phoneNumber) =>
      _remoteDataSource.sendOtp(phoneNumber);

  @override
  Future<User> verifyOtp({required String phoneNumber, required String otp}) =>
      _remoteDataSource.verifyOtp(phoneNumber: phoneNumber, otp: otp);

  @override
  Future<void> createMpin(String mpin) => _localDataSource.saveMpin(mpin);

  @override
  Future<bool> verifyMpin(String mpin) async {
    final stored = await _localDataSource.getMpin();
    return stored == null || stored == mpin;
  }

  @override
  Future<bool> authenticateBiometric() async => true;
}
