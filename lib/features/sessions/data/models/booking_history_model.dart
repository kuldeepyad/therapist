
import '../../domain/entities/appointment_detail_entity.dart';
import '../../domain/entities/booking_history_entity.dart';
import 'appointment_detail_model.dart';

class BookingHistoryModel extends BookingHistoryEntity {
  BookingHistoryModel({
    required super.appointmentId,
    required super.bookingDate,
    required super.duration,
    required super.bookingType,
    required super.type,
    required super.amount,
    required super.paymentStatus,
    required super.status,
    required super.therapistDetailEntity,
    required super.bookingSlots,

  });

  factory BookingHistoryModel.fromJson(Map<String, dynamic> json) {
    return BookingHistoryModel(
      appointmentId: json['appointmentId'] ?? "",
      bookingDate: json['bookingDate'] != null ? DateTime.parse(json['bookingDate']) : DateTime.now(),
      duration: json['duration'] ?? 0,
      bookingType:json['bookingType'] ?? "",
      type: json['type'] ?? "",
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentStatus: json['paymentStatus'] ?? "",
      status: json['status'] ?? "",
      therapistDetailEntity:json['profile_details'] != null ? TherapistDetailModel.fromJson(json['profile_details']) : null,
      bookingSlots: json['bookingSlots'] != null
          ? (json['bookingSlots'] as List)
          .map((e) =>
          BookingSlotModel.fromJson(e as Map<String, dynamic>))
          .toList()
          : <BookingSlotEntity>[],

    );
  }

  factory BookingHistoryModel.fromEntity(BookingHistoryEntity entity) {
    return BookingHistoryModel(
        appointmentId: entity.appointmentId,
        bookingDate:entity.bookingDate,
        duration: entity.duration,
        bookingType: entity.bookingType,
        type: entity.type,
        amount: entity.amount,
        therapistDetailEntity: entity.therapistDetailEntity,
        paymentStatus: entity.paymentStatus,
        status: entity.status,
        bookingSlots: entity.bookingSlots

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appointmentId': appointmentId,
      'bookingDate': bookingDate,
      'duration': duration,
      'bookingType': bookingType,
      'type': type,
      'amount': amount,
      'therapist': therapistDetailEntity,
      'paymentStatus': paymentStatus,
      'status': status,
      'bookingSlots': bookingSlots,
    };
  }
}

class TherapistDetailModel extends TherapistDetailEntity {
  TherapistDetailModel({
    required super.name,
    required super.specialization,
    required super.gender,
  });

  factory TherapistDetailModel.fromJson(Map<String, dynamic> json) {
    return TherapistDetailModel(
      name: json['name'] ?? "",
      specialization: json['specialization'] ?? "",
      gender: json['gender'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'specialization': specialization,
      'gender': gender,
    };
  }
}






