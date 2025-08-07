import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/appointment_entity.dart';
import '../../../domain/use_cases/get_appointment_usecase.dart';

part 'upcoming_appointment_event.dart';
part 'upcoming_appointment_state.dart';

class UpcomingAppointmentBloc
    extends Bloc<UpcomingAppointmentEvent, UpcomingAppointmentState> {
  final GetAppointmentsUsecase getAppointmentsUsecase;

  UpcomingAppointmentBloc({required this.getAppointmentsUsecase})
      : super(UpcomingAppointmentInitial()) {
    on<UpcomingAppointmentEvent>((event, emit) {});

    on<GetUpcomingAppointmentEvent>(_onGetUpcomingAppointment);
  }

  Future<void> _onGetUpcomingAppointment(GetUpcomingAppointmentEvent event,
      Emitter<UpcomingAppointmentState> emit) async {
    emit(UpcomingAppointmentLoading());
    final failureOrSuccess = await getAppointmentsUsecase(GetAppointmentsParams(
        token: event.token, therapistid: event.therapistId, status: 1));

    failureOrSuccess.fold(
      (failure) => emit(UpcomingAppointmentError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (appointments) =>
          emit(UpcomingAppointmentSuccess(appointments: appointments)),
    );
  }
}
