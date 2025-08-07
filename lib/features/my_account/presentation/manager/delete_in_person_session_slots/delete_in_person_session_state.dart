part of 'delete_in_person_session_bloc.dart';

// @immutable
// sealed class DeleteInPersonSessionState {}
//
// final class DeleteInPersonSessionInitial extends DeleteInPersonSessionState {}


sealed class DeleteInPersonSessionState extends Equatable {
  const DeleteInPersonSessionState();

  @override
  List<Object> get props => [];
}

class DeleteSessionSlotsInPersonInitial extends DeleteInPersonSessionState {}

class DeleteSessionSlotsInPersonLoading extends DeleteInPersonSessionState {}

class DeleteSessionSlotsInPersonSuccess extends DeleteInPersonSessionState {
  // final List<SessionSlotsEntity> sessionSlots;
  //
  // const SessionSlotsPreconsultationSuccess({required this.sessionSlots});
  //
  // @override
  // List<Object> get props => [sessionSlots];
}

class DeleteSessionSlotsInPersonError extends DeleteInPersonSessionState {
  final int statusCode;
  final String message;

  const DeleteSessionSlotsInPersonError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}