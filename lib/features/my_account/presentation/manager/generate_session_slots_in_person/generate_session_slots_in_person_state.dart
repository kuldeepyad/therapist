part of 'generate_session_slots_in_person_bloc.dart';

sealed class GenerateSessionSlotsInPersonState extends Equatable {
  const GenerateSessionSlotsInPersonState();

  @override
  List<Object> get props => [];
}

class GenerateSessionSlotsInPersonInitial extends GenerateSessionSlotsInPersonState {}

class GenerateSessionSlotsInPersonLoading extends GenerateSessionSlotsInPersonState {}

class GenerateSessionSlotsInPersonSuccess extends GenerateSessionSlotsInPersonState {
  // final List<SessionSlotsEntity> sessionSlots;
  //
  // const SessionSlotsPreconsultationSuccess({required this.sessionSlots});
  //
  // @override
  // List<Object> get props => [sessionSlots];
}

class GenerateSessionSlotsInPersonError extends GenerateSessionSlotsInPersonState {
  final int statusCode;
  final String message;

  const GenerateSessionSlotsInPersonError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}