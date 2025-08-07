part of 'user_type_bloc.dart';

sealed class UserTypeState extends Equatable {
  const UserTypeState();

  @override
  List<Object?> get props => [];
}

final class UserTypeInitial extends UserTypeState {}

class UserTypeLoading extends UserTypeState {}

class UserTypeLoaded extends UserTypeState {
  final List<UserTypeEntity> userTypes;

  const UserTypeLoaded({required this.userTypes});

  @override
  List<Object?> get props => [userTypes];
}

class UserTypeReadAll extends UserTypeState {}

class UserTypeError extends UserTypeState {
  final int statusCode;
  final String message;

  const UserTypeError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}
