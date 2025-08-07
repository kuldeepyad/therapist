import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/appointment_entity.dart';
import '../../../domain/use_cases/get_appointment_usecase.dart';

part 'cancelled_appointment_event.dart';
part 'cancelled_appointment_state.dart';

class CancelledAppointmentBloc
    extends Bloc<CancelledAppointmentEvent, CancelledAppointmentState> {
  final GetAppointmentsUsecase getAppointmentsUsecase;

  CancelledAppointmentBloc({required this.getAppointmentsUsecase})
      : super(CancelledAppointmentInitial()) {
    on<CancelledAppointmentEvent>((event, emit) {});

    on<GetCancelledAppointmentEvent>(_onGetCancelledAppointment);
  }

  Future<void> _onGetCancelledAppointment(GetCancelledAppointmentEvent event,
      Emitter<CancelledAppointmentState> emit) async {
    emit(CancelledAppointmentLoading());
    final failureOrSuccess = await getAppointmentsUsecase(GetAppointmentsParams(
        token: event.token, therapistid: event.therapistId, status: 5));

    failureOrSuccess.fold(
      (failure) => emit(CancelledAppointmentError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (appointments) =>
          emit(CancelledAppointmentSuccess(appointments: appointments)),
    );
  }
}
