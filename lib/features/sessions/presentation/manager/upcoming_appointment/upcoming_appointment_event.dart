part of 'upcoming_appointment_bloc.dart';

sealed class UpcomingAppointmentEvent extends Equatable {
  const UpcomingAppointmentEvent();

  @override
  List<Object?> get props => [];
}

class GetUpcomingAppointmentEvent extends UpcomingAppointmentEvent {
  final String token;
  final String therapistId;

  const GetUpcomingAppointmentEvent({
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token, therapistId];
}
