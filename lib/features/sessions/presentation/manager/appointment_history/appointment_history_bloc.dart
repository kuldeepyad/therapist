import 'package:bloc/bloc.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_booking_history_usecase.dart';

import '../../../../../core/utils/utils.dart';
import 'appointment_history_event.dart';
import 'appointment_history_state.dart';

class AppointmentHistoryBloc extends Bloc<AppointmentHistoryEvent, AppointmentHistoryState> {
  final GetBookingHistoryUsecase getBookingHistoryUseCase;

  AppointmentHistoryBloc({required this.getBookingHistoryUseCase})
      : super(AppointmentHistoryInitial()) {
    on<AppointmentHistoryEvent>((event, emit) {});

    on<GetAppointmentHistoryEvent>(_onGetCancelledAppointment);
  }

  Future<void> _onGetCancelledAppointment(GetAppointmentHistoryEvent event,
      Emitter<AppointmentHistoryState> emit) async {
    emit(AppointmentHistoryLoading());
    final failureOrSuccess = await getBookingHistoryUseCase(GetAppointmentsParams(
        token: event.token, clientId: event.clientId, ));

    failureOrSuccess.fold(
          (failure) => emit(AppointmentHistoryError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (appointments) =>
          emit(AppointmentHistorySuccess(appointmentHistory: appointments)),
    );
  }
}
