part of 'book_appointment_bloc.dart';

sealed class BookAppointmentState extends Equatable {
  const BookAppointmentState();

  @override
  List<Object> get props => [];
}

class BookAppointmentInitial extends BookAppointmentState {}

class BookAppointmentLoading extends BookAppointmentState {}

class BookAppointmentSuccess extends BookAppointmentState {
  final String bookingId;

  const BookAppointmentSuccess({required this.bookingId});

  @override
  List<Object> get props => [bookingId];
}

class BookAppointmentError extends BookAppointmentState {
  final int statusCode;
  final String message;

  const BookAppointmentError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
