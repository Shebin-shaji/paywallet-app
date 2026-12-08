import 'package:paywallet_app/core/constants/api_constants.dart';
import 'package:paywallet_app/core/network/dio_client.dart';
import 'package:paywallet_app/features/authentication/data/models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<void> sendOtp(String phoneNumber);
  Future<UserModel> verifyOtp({
    required String phoneNumber,
    required String otp,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._client);

  final DioClient _client;

  @override
  Future<void> sendOtp(String phoneNumber) async {
    await _client.post(
      ApiConstants.sendOtp,
      data: <String, dynamic>{'phone_number': phoneNumber},
    );
  }

  @override
  Future<UserModel> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    await _client.post(
      ApiConstants.verifyOtp,
      data: <String, dynamic>{'phone_number': phoneNumber, 'otp': otp},
    );
    return UserModel(id: 'user_1', phoneNumber: phoneNumber, hasMpin: false);
  }
}

