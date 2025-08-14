import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:therapist/features/sessions/domain/entities/appointment_entity.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/get_appointment_details_usecase.dart';

part 'appointment_details_event.dart';
part 'appointment_details_state.dart';

class AppointmentDetailsBloc extends Bloc<AppointmentDetailsEvent, AppointmentDetailsState> {


  final GetAppointmentDetailsUsecase getAppointmentDetailsUsecase;


  AppointmentDetailsBloc({required this.getAppointmentDetailsUsecase}) : super(AppointmentDetailsInitial()) {
    on<AppointmentDetailsEvent>((event, emit) {
    });

    on<GetAppointmentDetailsEvent>(_onGetAppointmentDetails);


  }


  Future<void> _onGetAppointmentDetails(GetAppointmentDetailsEvent event,
      Emitter<AppointmentDetailsState> emit) async {
    emit(AppointmentDetailsLoading());
    final failureOrSuccess = await getAppointmentDetailsUsecase(
        AppointmentDetailsParams(token: event.token, appointmentId: event.appointmentId));

    failureOrSuccess.fold(
          (failure) => emit(AppointmentDetailsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (appointmentDetails) => emit(AppointmentDetailsSuccess(appointmentDetails: appointmentDetails)),
    );
  }
  
}
