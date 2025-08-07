part of 'verify_otp_bloc.dart';

sealed class VerifyOtpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MobileVerifyOtpEvent extends VerifyOtpEvent {
  final String countryCode;
  final String mobile;
  final String otp;

  MobileVerifyOtpEvent(
      {required this.countryCode, required this.mobile, required this.otp});

  @override
  List<Object?> get props => [mobile, countryCode, otp];
}

class EmailVerifyOtpEvent extends VerifyOtpEvent {
  final String email;
  final String otp;

  EmailVerifyOtpEvent({required this.email, required this.otp});

  @override
  List<Object?> get props => [email, otp];
}
