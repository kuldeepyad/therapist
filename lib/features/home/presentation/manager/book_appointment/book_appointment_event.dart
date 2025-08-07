part of 'book_appointment_bloc.dart';

sealed class BookAppointmentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class BookSessionEvent extends BookAppointmentEvent {
  final String token;
  final String userId;
  final String bookingDate;
  final int duration;
  final List<Map<String, String>> bookingSlots;
  final String bookingType;
  final String therapistId;



  BookSessionEvent({
    required this.token,
    required this.userId,
    required this.bookingDate,
    required this.duration,
    required this.bookingSlots,
    required this.bookingType,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [
        token,
        userId,
        bookingDate,
        duration,
        bookingSlots,
        bookingType,
    therapistId,
      ];
}
