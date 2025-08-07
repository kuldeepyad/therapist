part of 'send_otp_bloc.dart';

sealed class SendOtpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MobileSendOtpEvent extends SendOtpEvent {
  final String countryCode;
  final String mobile;

  MobileSendOtpEvent({required this.countryCode, required this.mobile});

  @override
  List<Object?> get props => [mobile, countryCode];
}

class EmailSendOtpEvent extends SendOtpEvent {
  final String email;

  EmailSendOtpEvent({required this.email});

  @override
  List<Object?> get props => [email];
}
