part of 'cancelled_appointment_bloc.dart';

sealed class CancelledAppointmentState extends Equatable {
  const CancelledAppointmentState();
  @override
  List<Object> get props => [];
}

class CancelledAppointmentInitial extends CancelledAppointmentState {}

class CancelledAppointmentLoading extends CancelledAppointmentState {}

class CancelledAppointmentSuccess extends CancelledAppointmentState {
  final List<AppointmentEntity> appointments;

  const CancelledAppointmentSuccess({required this.appointments});

  @override
  List<Object> get props => [appointments];
}

class CancelledAppointmentError extends CancelledAppointmentState {
  final int statusCode;
  final String message;

  const CancelledAppointmentError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
