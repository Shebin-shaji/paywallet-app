import 'package:flutter/foundation.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/authenticate_biometric.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/create_mpin.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/send_otp.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/verify_mpin.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/verify_otp.dart';
import 'package:paywallet_app/features/authentication/presentation/bloc/auth_event.dart';
import 'package:paywallet_app/features/authentication/presentation/bloc/auth_state.dart';

class AuthBloc extends ValueNotifier<AuthState> {
  AuthBloc({
    required this._sendOtp,
    required this._verifyOtp,
    required this._createMpin,
    required this._verifyMpin,
    required this._authenticateBiometric,
  }) : super(const AuthInitial());

  final SendOtp _sendOtp;
  final VerifyOtp _verifyOtp;
  final CreateMpin _createMpin;
  final VerifyMpin _verifyMpin;
  final AuthenticateBiometric _authenticateBiometric;

  Future<void> add(AuthEvent event) async {
    value = const AuthLoading();
    try {
      switch (event) {
        case SendOtpRequested(:final phoneNumber):
          await _sendOtp(phoneNumber);
          value = OtpSentSuccess(phoneNumber);
        case VerifyOtpRequested(:final phoneNumber, :final otp):
          final user = await _verifyOtp(phoneNumber: phoneNumber, otp: otp);
          value = OtpVerifiedSuccess(user);
        case CreateMpinRequested(:final mpin):
          await _createMpin(mpin);
          value = const MpinAuthenticated();
        case VerifyMpinRequested(:final mpin):
          final ok = await _verifyMpin(mpin);
          value = ok
              ? const MpinAuthenticated()
              : const AuthFailure('Invalid MPIN');
        case BiometricAuthRequested():
          final ok = await _authenticateBiometric();
          value = ok
              ? const MpinAuthenticated()
              : const AuthFailure('Biometric authentication failed');
      }
    } catch (e) {
      value = AuthFailure(e.toString());
    }
  }
}
