import 'package:equatable/equatable.dart';

sealed class SessionNotesEvent extends Equatable {
  const SessionNotesEvent();

  @override
  List<Object?> get props => [];
}

class GetSessionNotesEvent extends SessionNotesEvent {
  final String token;
  final String clientId;
  final String therapistId;

  const GetSessionNotesEvent({
    required this.token,
    required this.clientId,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token, clientId, therapistId];
}

class GetSessionNotesAppointmentEvent extends SessionNotesEvent {
  final String token;
  final String appointmentId;

  const GetSessionNotesAppointmentEvent({
    required this.token,
    required this.appointmentId,
  });

  @override
  List<Object?> get props => [token, appointmentId];
}
