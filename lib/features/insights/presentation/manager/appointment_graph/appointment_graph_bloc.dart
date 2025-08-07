import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:therapist/features/insights/domain/use_cases/appointment_graph_usecase.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/appointment_graph_entity.dart';

part 'appointment_graph_event.dart';
part 'appointment_graph_state.dart';

class AppointmentGraphBloc extends Bloc<AppointmentGraphEvent, AppointmentGraphState> {
  final GetAppointmentGraphUsecase getAppointmentGraphUsecase;

  AppointmentGraphBloc({
    required this.getAppointmentGraphUsecase,
  }) : super(AppointmentGraphInitial()) {
    on<AppointmentGraphEvent>((event, emit) {});
    on<GetAppointmentGraph>(_onGetAppointmentGraphs);
  }

  Future<void> _onGetAppointmentGraphs(GetAppointmentGraph event,
      Emitter<AppointmentGraphState> emit) async {
    emit(AppointmentGraphLoading());
    final failureOrSuccess = await getAppointmentGraphUsecase(
      event.token,
    );

    failureOrSuccess.fold(
      (failure) => emit(AppointmentGraphError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (appointmentGraphs) =>
          emit(AppointmentGraphSuccess(appointmentGraph: appointmentGraphs)),
    );
  }
}
