part of 'appointment_details_bloc.dart';

sealed class AppointmentDetailsState extends Equatable {
  const AppointmentDetailsState();

  @override
  List<Object> get props => [];
}

class AppointmentDetailsInitial extends AppointmentDetailsState {}

class AppointmentDetailsLoading extends AppointmentDetailsState {}

class AppointmentDetailsSuccess extends AppointmentDetailsState {
  final AppointmentDetailsEntity appointmentDetails;

  const AppointmentDetailsSuccess({required this.appointmentDetails});

  @override
  List<Object> get props => [appointmentDetails];
}

class AppointmentDetailsError extends AppointmentDetailsState {
  final int statusCode;
  final String message;

  const AppointmentDetailsError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
