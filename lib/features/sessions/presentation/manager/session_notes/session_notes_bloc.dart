import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_session_notes_appointment_usecase.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_session_notes_usecase.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_evet.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_state.dart';

import '../../../../../core/utils/utils.dart';

class SessionNotesBloc extends Bloc<SessionNotesEvent, SessionNotesState> {
  final GetSessionNoteUsecase sessionNotesUsecase;
  final GetSessionNotesAppointmentUsecase getSessionNotesAppointmentUsecase;

  SessionNotesBloc(
      {required this.sessionNotesUsecase,
      required this.getSessionNotesAppointmentUsecase})
      : super(SessionNotesInitial()) {
    on<SessionNotesEvent>((event, emit) {});

    on<GetSessionNotesEvent>(_onGetCancelledAppointment);
    on<GetSessionNotesAppointmentEvent>(_onGetSessionNotesAppointmentEvent);
  }

  Future<void> _onGetCancelledAppointment(
      GetSessionNotesEvent event, Emitter<SessionNotesState> emit) async {
    emit(SessionNotesLoading());
    final failureOrSuccess = await sessionNotesUsecase(GetSessionNotesParams(
      token: event.token,
      clientId: event.clientId,
      therapistId: event.therapistId,
    ));

    failureOrSuccess.fold(
      (failure) => emit(SessionNotesError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (sessionNotes) => emit(SessionNotesSuccess(sessionNotes: sessionNotes)),
    );
  }

  FutureOr<void> _onGetSessionNotesAppointmentEvent(
      GetSessionNotesAppointmentEvent event, Emitter<SessionNotesState> emit) async {


    emit(SessionNotesLoading());
    final failureOrSuccess = await getSessionNotesAppointmentUsecase(GetSessionNotesAppointmentParams(
      token: event.token,
      appointmentId: event.appointmentId,
    ));

    failureOrSuccess.fold(
          (failure) => emit(SessionNotesError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (sessionNotes) => emit(SessionNotesSuccess(sessionNotes: sessionNotes)),
    );

  }
}
