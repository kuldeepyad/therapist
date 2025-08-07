part of 'token_bloc.dart';

sealed class TokenEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RefreshTokenEvent extends TokenEvent {
  final String refreshToken;

  RefreshTokenEvent({required this.refreshToken});

  @override
  List<Object?> get props => [refreshToken];
}
