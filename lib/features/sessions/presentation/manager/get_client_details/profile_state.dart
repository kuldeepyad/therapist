part of 'profile_bloc.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();
  @override
  List<Object> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final UserEntity user;

  const ProfileSuccess({required this.user});

  @override
  List<Object> get props => [user];
}

class ProfileError extends ProfileState {
  final int statusCode;
  final String message;

  const ProfileError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
