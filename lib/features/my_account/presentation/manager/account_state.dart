part of 'account_bloc.dart';

sealed class AccountState extends Equatable {
  const AccountState();
  @override
  List<Object> get props => [];
}

class AccountInitial extends AccountState {}

class AccountLoading extends AccountState {}

class AccountSuccess extends AccountState {
  final TherapistEntity therapist;

  const AccountSuccess({required this.therapist});

  @override
  List<Object> get props => [therapist];
}

class AccountError extends AccountState {
  final int statusCode;
  final String message;

  const AccountError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
