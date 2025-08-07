part of 'token_bloc.dart';

sealed class TokenState extends Equatable {
  const TokenState();

  @override
  List<Object> get props => [];
}

class TokenInitial extends TokenState {}

class TokenLoading extends TokenState {}

class TokenSuccess extends TokenState {
  final String accessToken;

  const TokenSuccess({required this.accessToken});

  @override
  List<Object> get props => [accessToken];
}

class TokenError extends TokenState {
  final int statusCode;
  final String message;

  const TokenError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
