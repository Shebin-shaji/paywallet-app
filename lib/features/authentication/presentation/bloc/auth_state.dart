import 'package:paywallet_app/features/authentication/domain/entities/user.dart';

sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class OtpSentSuccess extends AuthState {
  const OtpSentSuccess(this.phoneNumber);
  final String phoneNumber;
}

class OtpVerifiedSuccess extends AuthState {
  const OtpVerifiedSuccess(this.user);
  final User user;
}

class MpinAuthenticated extends AuthState {
  const MpinAuthenticated();
}

class AuthFailure extends AuthState {
  const AuthFailure(this.message);
  final String message;
}

