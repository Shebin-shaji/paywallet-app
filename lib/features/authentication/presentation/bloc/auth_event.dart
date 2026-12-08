sealed class AuthEvent {
  const AuthEvent();
}

class SendOtpRequested extends AuthEvent {
  const SendOtpRequested(this.phoneNumber);
  final String phoneNumber;
}

class VerifyOtpRequested extends AuthEvent {
  const VerifyOtpRequested({required this.phoneNumber, required this.otp});
  final String phoneNumber;
  final String otp;
}

class CreateMpinRequested extends AuthEvent {
  const CreateMpinRequested(this.mpin);
  final String mpin;
}

class VerifyMpinRequested extends AuthEvent {
  const VerifyMpinRequested(this.mpin);
  final String mpin;
}

class BiometricAuthRequested extends AuthEvent {
  const BiometricAuthRequested();
}

