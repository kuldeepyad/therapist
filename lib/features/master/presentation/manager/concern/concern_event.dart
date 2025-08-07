part of 'concern_bloc.dart';

sealed class ConcernEvent extends Equatable {
  const ConcernEvent();

  @override
  List<Object?> get props => [];
}

class FetchConcernEvent extends ConcernEvent {
  final String userType;
  final String token;

  const FetchConcernEvent({
    required this.userType,
    required this.token,
  });

  @override
  List<Object?> get props => [userType, token];
}
