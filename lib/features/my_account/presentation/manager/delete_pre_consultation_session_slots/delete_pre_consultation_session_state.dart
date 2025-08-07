part of 'delete_pre_consultation_session_bloc.dart';

sealed class DeletePreConsultationSessionState extends Equatable {
  const DeletePreConsultationSessionState();

  @override
  List<Object> get props => [];
}

class DeleteSessionSlotsPreConsultationInitial extends DeletePreConsultationSessionState {}

class DeleteSessionSlotsPreConsultationLoading extends DeletePreConsultationSessionState {}

class DeleteSessionSlotsPreConsultationSuccess extends DeletePreConsultationSessionState {
  // final List<SessionSlotsEntity> sessionSlots;
  //
  // const SessionSlotsPreconsultationSuccess({required this.sessionSlots});
  //
  // @override
  // List<Object> get props => [sessionSlots];
}

class DeleteSessionSlotsPreConsultationError extends DeletePreConsultationSessionState {
  final int statusCode;
  final String message;

  const DeleteSessionSlotsPreConsultationError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}