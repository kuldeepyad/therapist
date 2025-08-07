part of 'user_type_bloc.dart';

sealed class UserTypeEvent extends Equatable {
  const UserTypeEvent();
  @override
  List<Object?> get props => [];
}

class FetchUserTypeEvent extends UserTypeEvent {
  final String token;

  const FetchUserTypeEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
