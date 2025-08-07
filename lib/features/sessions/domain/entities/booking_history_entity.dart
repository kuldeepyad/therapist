import 'appointment_detail_entity.dart';

class BookingHistoryEntity {
  final String appointmentId;
  final DateTime bookingDate;
  final int duration;
  final String type;
  final String bookingType;
  final double amount;
  final String paymentStatus;
  final String status;
  final TherapistDetailEntity? therapistDetailEntity;
  final List<BookingSlotEntity> bookingSlots;

  const BookingHistoryEntity({
    required this.appointmentId,
    required this.bookingDate,
    required this.duration,
    required this.type,
    required this.bookingType,
    required this.amount,
    required this.paymentStatus,
    required this.status,
    this.therapistDetailEntity,
    required this.bookingSlots

  });
}

class TherapistDetailEntity {
  final String name;
  final String specialization;
  final String gender;


  const TherapistDetailEntity( {
    required this.name,
    required this.specialization,
    required this.gender,

  });
}



