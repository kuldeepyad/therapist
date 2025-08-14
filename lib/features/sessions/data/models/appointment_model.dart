// FILE: lib/features/appointments/data/models/appointment_model.dart

import '../../domain/entities/appointment_entity.dart';

// --- Sub-Models for Nested Objects ---

class ClientSummaryInfoModel extends ClientSummaryInfoEntity {
  const ClientSummaryInfoModel({
    required super.id,
    super.clientNo,
    required super.name,
    super.phoneNumber,
    super.email,
  });

  factory ClientSummaryInfoModel.fromJson(Map<String, dynamic> json) {
    return ClientSummaryInfoModel(
      id: json['_id'] as String? ?? '',
      clientNo: json['client_no'] as String?,
      name: json['name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'client_no': clientNo,
      'name': name,
      'phone_number': phoneNumber,
      'email': email,
    };
  }
}

class TherapistSummaryInfoModel extends TherapistSummaryInfoEntity {
  const TherapistSummaryInfoModel({
    required super.id,
    required super.name,
    super.email,
    super.phoneNumber,
  });

  factory TherapistSummaryInfoModel.fromJson(Map<String, dynamic> json) {
    return TherapistSummaryInfoModel(
      id: json['_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String?,
      phoneNumber: json['phone_number'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
    };
  }
}

class BookingSlotModel extends BookingSlotEntity {
  const BookingSlotModel({required super.id, required super.startTime, required super.endTime});

  factory BookingSlotModel.fromJson(Map<String, dynamic> json) {
    return BookingSlotModel(
      id: json['_id'] as String? ?? '',
      startTime: json['startTime'] as String? ?? '',
      endTime: json['endTime'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'startTime': startTime, 'endTime': endTime};
  }
}

// --- Main Appointment Model (with Two Factories) ---

class AppointmentModel extends AppointmentEntity {
  const AppointmentModel({
    required super.id,
    required super.appointmentNo,
    required super.therapist,
    required super.user,
    required super.bookingDate,
    required super.bookingDuration,
    required super.bookingSlots,
    required super.sessionType,
    required super.appointmentType,
    required super.bookingStatus,
    required super.amount,
    required super.paymentStatus,
    required super.paymentId,
    required super.priceType,
    required super.meetLink,
    super.createdAt,
    super.updatedAt,
  });

  /// Factory for parsing the **LIST API** (summary) JSON.
  factory AppointmentModel.fromSummaryJson(Map<String, dynamic> json) {
    final simpleUserJson = json['user_id'] as Map<String, dynamic>? ?? {};

    return AppointmentModel(
      id: json['_id'] as String? ?? '',
      appointmentNo: json['appointment_no'] as String? ?? '',
      // Manually construct the summary objects from the limited data
      therapist: TherapistSummaryInfoModel(id: json['therapist_id'] as String? ?? '', name: ''),
      user: ClientSummaryInfoModel(id: simpleUserJson['_id'] as String? ?? '', name: simpleUserJson['name'] as String? ?? ''),
      bookingDate: DateTime.tryParse(json['booking_date'] as String? ?? '') ?? DateTime.now(),
      bookingDuration: json['booking_duration'] as int? ?? 0,
      bookingSlots: (json['booking_slots'] as List<dynamic>? ?? [])
          .map((slotJson) => BookingSlotModel.fromJson(slotJson as Map<String, dynamic>))
          .toList(),
      sessionType: SessionType.fromString(json['sessionType'] as String?),
      appointmentType: AppointmentType.fromString(json['appointmentType'] as String?),
      bookingStatus: BookingStatus.fromInt(json['booking_status'] as int?),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentStatus: PaymentStatus.fromInt(json['payment_status'] as int?),
      paymentId: json['payment_id'] as String? ?? '',
      meetLink: json['meetLink'] as String? ?? '',
      priceType: json['price_type'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? ''),
    );
  }

  /// Factory for parsing the **DETAILS API** JSON.
  factory AppointmentModel.fromDetailJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['_id'] as String? ?? '',
      appointmentNo: json['appointment_no'] as String? ?? '',
      // Parse the full nested objects directly
      therapist: TherapistSummaryInfoModel.fromJson(json['therapist'] as Map<String, dynamic>? ?? {}),
      user: ClientSummaryInfoModel.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      bookingDate: DateTime.tryParse(json['booking_date'] as String? ?? '')?? DateTime.now(),
      bookingDuration: json['booking_duration'] as int? ?? 0,
      bookingSlots: (json['booking_slots'] as List<dynamic>? ?? [])
          .map((slotJson) => BookingSlotModel.fromJson(slotJson as Map<String, dynamic>))
          .toList(),
      sessionType: SessionType.fromString(json['sessionType'] as String?),
      appointmentType: AppointmentType.fromString(json['appointmentType'] as String?),
      bookingStatus: BookingStatus.fromInt(json['booking_status'] as int?),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentStatus: PaymentStatus.fromInt(json['payment_status'] as int?),
      paymentId: json['payment_id'] as String? ?? '',
      meetLink: json['meetLink'] as String? ?? '',
      priceType: json['price_type'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    // This will always serialize the full, detailed object.
    int _bookingStatusToInt(BookingStatus status) {
      switch (status) {
        case BookingStatus.upcoming: return 0;
        case BookingStatus.pending: return 1;
        case BookingStatus.completed: return 2;
        case BookingStatus.referToSage: return 3;
        case BookingStatus.joinMeet: return 4;
        case BookingStatus.cancelled: return 5;
        case BookingStatus.unknown: return -1;
      }
    }
    return {
      '_id': id,
      'appointment_no': appointmentNo,
      'therapist': (therapist as TherapistSummaryInfoModel).toJson(),
      'user': (user as ClientSummaryInfoModel).toJson(),
      'booking_date': bookingDate?.toIso8601String(),
      'booking_duration': bookingDuration,
      'booking_slots': (bookingSlots as List<BookingSlotModel>).map((slot) => slot.toJson()).toList(),
      'sessionType': sessionType.name,
      'appointmentType': appointmentType.name,
      'booking_status': _bookingStatusToInt(bookingStatus),
      'amount': amount,
      'payment_status': paymentStatus.index,
      'payment_id': paymentId,
      'price_type': priceType,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}