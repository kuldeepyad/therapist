part of 'generate_session_slots_pre_consultation_bloc.dart';

sealed class GenerateSessionSlotsPreConsultationState extends Equatable {
  const GenerateSessionSlotsPreConsultationState();

  @override
  List<Object> get props => [];
}

class GenerateSessionSlotsPreConsultationInitial extends GenerateSessionSlotsPreConsultationState {}

class GenerateSessionSlotsPreConsultationLoading extends GenerateSessionSlotsPreConsultationState {}

class GenerateSessionSlotsPreConsultationSuccess extends GenerateSessionSlotsPreConsultationState {
  // final List<SessionSlotsEntity> sessionSlots;
  //
  // const SessionSlotsPreconsultationSuccess({required this.sessionSlots});
  //
  // @override
  // List<Object> get props => [sessionSlots];
}

class GenerateSessionSlotsPreConsultationError extends GenerateSessionSlotsPreConsultationState {
  final int statusCode;
  final String message;

  const GenerateSessionSlotsPreConsultationError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}