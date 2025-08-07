part of 'completed_appointment_bloc.dart';

sealed class CompletedAppointmentState extends Equatable {
  const CompletedAppointmentState();
  @override
  List<Object> get props => [];
}

class CompletedAppointmentInitial extends CompletedAppointmentState {}

class CompletedAppointmentLoading extends CompletedAppointmentState {}

class CompletedAppointmentSuccess extends CompletedAppointmentState {
  final List<AppointmentEntity> appointments;

  const CompletedAppointmentSuccess({required this.appointments});

  @override
  List<Object> get props => [appointments];
}

class CompletedAppointmentError extends CompletedAppointmentState {
  final int statusCode;
  final String message;

  const CompletedAppointmentError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
