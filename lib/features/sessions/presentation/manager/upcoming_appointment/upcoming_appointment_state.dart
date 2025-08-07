part of 'upcoming_appointment_bloc.dart';

sealed class UpcomingAppointmentState extends Equatable {
  const UpcomingAppointmentState();
  @override
  List<Object> get props => [];
}

class UpcomingAppointmentInitial extends UpcomingAppointmentState {}

class UpcomingAppointmentLoading extends UpcomingAppointmentState {}

class UpcomingAppointmentSuccess extends UpcomingAppointmentState {
  final List<AppointmentEntity> appointments;

  const UpcomingAppointmentSuccess({required this.appointments});

  @override
  List<Object> get props => [appointments];
}

class UpcomingAppointmentError extends UpcomingAppointmentState {
  final int statusCode;
  final String message;

  const UpcomingAppointmentError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
