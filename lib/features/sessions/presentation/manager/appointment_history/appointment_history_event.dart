import 'package:equatable/equatable.dart';

sealed class AppointmentHistoryEvent extends Equatable {
  const AppointmentHistoryEvent();
  @override
  List<Object?> get props => [];
}

class GetAppointmentHistoryEvent extends AppointmentHistoryEvent {
  final String token;
  final String clientId;

  const GetAppointmentHistoryEvent({
    required this.token,
    required this.clientId,
  });

  @override
  List<Object?> get props => [token, clientId];
}
