part of 'slots_bloc.dart';

sealed class SlotsState extends Equatable {
  const SlotsState();

  @override
  List<Object> get props => [];
}

class SlotsInitial extends SlotsState {}

class SlotsLoading extends SlotsState {}

class SlotsSuccess extends SlotsState {
  final SessionSlotsEntity slots;

  const SlotsSuccess({required this.slots});

  @override
  List<Object> get props => [slots];
}

class SlotsError extends SlotsState {
  final int statusCode;
  final String message;

  const SlotsError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
