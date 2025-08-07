part of 'account_bloc.dart';

sealed class AccountEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UpdateTherapistEvent extends AccountEvent {
  final UpdateTherapistParams params;

   UpdateTherapistEvent({required this.params});

  @override
  List<Object?> get props => [params];
}

class GetUserEvent extends AccountEvent {
  final String token;
  final String userId;

  GetUserEvent({
    required this.token,
    required this.userId,
  });

  @override
  List<Object?> get props => [token,userId];
}


