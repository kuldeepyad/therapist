part of 'appointment_graph_bloc.dart';

sealed class AppointmentGraphEvent extends Equatable {
  const AppointmentGraphEvent();

  @override
  List<Object?> get props => [];
}

class GetAppointmentGraph extends AppointmentGraphEvent {
  final String token;

  const GetAppointmentGraph({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
