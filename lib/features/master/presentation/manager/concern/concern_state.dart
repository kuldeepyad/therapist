part of 'concern_bloc.dart';

sealed class ConcernState extends Equatable {
  const ConcernState();

  @override
  List<Object?> get props => [];
}

final class ConcernInitial extends ConcernState {}

class ConcernLoading extends ConcernState {}

class ConcernLoaded extends ConcernState {
  final List<ConcernEntity> concerns;

  const ConcernLoaded({required this.concerns});

  @override
  List<Object?> get props => [concerns];
}

class ConcernReadAll extends ConcernState {}

class ConcernError extends ConcernState {
  final int statusCode;
  final String message;

  const ConcernError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}
