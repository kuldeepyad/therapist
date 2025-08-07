import 'package:equatable/equatable.dart';
import 'package:therapist/features/sessions/domain/entities/booking_history_entity.dart';

sealed class AppointmentHistoryState extends Equatable {
  const AppointmentHistoryState();
  @override
  List<Object> get props => [];
}

class AppointmentHistoryInitial extends AppointmentHistoryState {}

class AppointmentHistoryLoading extends AppointmentHistoryState {}

class AppointmentHistorySuccess extends AppointmentHistoryState {
  final List<BookingHistoryEntity> appointmentHistory;

  const AppointmentHistorySuccess({required this.appointmentHistory});

  @override
  List<Object> get props => [appointmentHistory];
}

class AppointmentHistoryError extends AppointmentHistoryState {
  final int statusCode;
  final String message;

  const AppointmentHistoryError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
