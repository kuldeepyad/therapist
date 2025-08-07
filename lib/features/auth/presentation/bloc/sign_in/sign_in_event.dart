part of 'sign_in_bloc.dart';

sealed class SignInEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MobileSignInEvent extends SignInEvent {
  final String countryCode;
  final String mobile;

  MobileSignInEvent({required this.countryCode, required this.mobile});

  @override
  List<Object?> get props => [mobile, countryCode];
}

class EmailSignInEvent extends SignInEvent {
  final String email;

  EmailSignInEvent({required this.email});

  @override
  List<Object?> get props => [email];
}
