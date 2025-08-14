import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/appointment_entity.dart';
import '../../../domain/use_cases/get_appointment_usecase.dart';


part 'completed_appointment_event.dart';
part 'completed_appointment_state.dart';

class CompletedAppointmentBloc
    extends Bloc<CompletedAppointmentEvent, CompletedAppointmentState> {
  final GetCompletedAppointmentUsecase getAppointmentsUsecase;

  CompletedAppointmentBloc({required this.getAppointmentsUsecase})
      : super(CompletedAppointmentInitial()) {
    on<CompletedAppointmentEvent>((event, emit) {});

    on<GetCompletedAppointmentEvent>(_onGetCompletedAppointment);
  }

  Future<void> _onGetCompletedAppointment(GetCompletedAppointmentEvent event,
      Emitter<CompletedAppointmentState> emit) async {
    emit(CompletedAppointmentLoading());
    final failureOrSuccess = await getAppointmentsUsecase(GetAppointmentParams(
        token: event.token, therapistId: event.therapistId));

    failureOrSuccess.fold(
      (failure) => emit(CompletedAppointmentError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (appointments) =>
          emit(CompletedAppointmentSuccess(appointments: appointments)),
    );
  }
}
