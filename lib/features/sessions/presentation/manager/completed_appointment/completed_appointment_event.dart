part of 'completed_appointment_bloc.dart';

sealed class CompletedAppointmentEvent extends Equatable {
  const CompletedAppointmentEvent();
  @override
  List<Object?> get props => [];
}

class GetCompletedAppointmentEvent extends CompletedAppointmentEvent {
  final String token;
  final String therapistId;

  const GetCompletedAppointmentEvent({
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token, therapistId];
}
