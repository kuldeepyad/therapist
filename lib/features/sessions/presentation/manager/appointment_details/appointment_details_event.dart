part of 'appointment_details_bloc.dart';

sealed class AppointmentDetailsEvent extends Equatable {
  const AppointmentDetailsEvent();
  @override
  List<Object?> get props => [];
}

class GetAppointmentDetailsEvent extends AppointmentDetailsEvent {
  final String token;
  final String appointmentId;

  const GetAppointmentDetailsEvent({
    required this.token,
    required this.appointmentId,
  });

  @override
  List<Object?> get props => [token, appointmentId];
}
