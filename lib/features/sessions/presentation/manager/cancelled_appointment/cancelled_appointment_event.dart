part of 'cancelled_appointment_bloc.dart';

sealed class CancelledAppointmentEvent extends Equatable {
  const CancelledAppointmentEvent();
  @override
  List<Object?> get props => [];
}

class GetCancelledAppointmentEvent extends CancelledAppointmentEvent {
  final String token;
  final String therapistId;

  const GetCancelledAppointmentEvent({
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token, therapistId];
}
