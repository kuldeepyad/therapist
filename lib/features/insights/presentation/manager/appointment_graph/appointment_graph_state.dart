part of 'appointment_graph_bloc.dart';

sealed class AppointmentGraphState extends Equatable {
  const AppointmentGraphState();

  @override
  List<Object> get props => [];
}

class AppointmentGraphInitial extends AppointmentGraphState {}

class AppointmentGraphLoading extends AppointmentGraphState {}

class AppointmentGraphSuccess extends AppointmentGraphState {
  final AppointmentGraphEntity appointmentGraph;

  const AppointmentGraphSuccess({required this.appointmentGraph});

  @override
  List<Object> get props => [appointmentGraph];
}

class AppointmentGraphError extends AppointmentGraphState {
  final int statusCode;
  final String message;

  const AppointmentGraphError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}

