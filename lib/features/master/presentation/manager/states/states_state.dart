part of 'states_bloc.dart';

sealed class StatesState extends Equatable {
  const StatesState();

  @override
  List<Object?> get props => [];
}

final class StatesInitial extends StatesState {}

class StatesLoading extends StatesState {}

class StatesLoaded extends StatesState {
  final List<StateEntity> states;

  const StatesLoaded({required this.states});

  @override
  List<Object?> get props => [states];
}

class StatesReadAll extends StatesState {}

class StatesError extends StatesState {
  final int statusCode;
  final String message;

  const StatesError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}
