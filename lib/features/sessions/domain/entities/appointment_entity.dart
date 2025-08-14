// FILE: lib/features/appointments/domain/entities/appointment_entity.dart

import 'package:equatable/equatable.dart';

// --- Enums for Type Safety ---

enum BookingStatus {
  upcoming,   // 0
  pending,    // 1
  completed,  // 2
  referToSage,// 3
  joinMeet,   // 4
  cancelled,  // 5
  unknown;

  static BookingStatus fromInt(int? status) {
    switch (status) {
      case 0: return upcoming;
      case 1: return pending;
      case 2: return completed;
      case 3: return referToSage;
      case 4: return joinMeet;
      case 5: return cancelled;
      default: return unknown;
    }
  }
}

enum PaymentStatus {
  pending,    // Assuming 0
  captured,   // Assuming 1
  failed,     // Assuming 2
  unknown;

  static PaymentStatus fromInt(int? status) {
    switch (status) {
      case 0: return pending;
      case 1: return captured;
      case 2: return failed;
      default: return unknown;
    }
  }
}

enum SessionType {
  online,
  inperson,
  unknown;

  static SessionType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'online': return online;
      case 'inperson': return inperson;
      default: return unknown;
    }
  }
}

enum AppointmentType {
  affordable,
  session,
  preconsultation,
  unknown;

  static AppointmentType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'affordable': return affordable;
      case 'session': return session;
      case 'preconsultation': return preconsultation;
      default: return unknown;
    }
  }
}

// --- Sub-Entities for Nested Objects ---

// Represents the detailed client/user summary.
class ClientSummaryInfoEntity extends Equatable {
  final String id;
  final String? clientNo;
  final String name;
  final String? phoneNumber;
  final String? email;

  const ClientSummaryInfoEntity({
    required this.id,
    this.clientNo,
    required this.name,
    this.phoneNumber,
    this.email,
  });

  @override
  List<Object?> get props => [id, name, email];
}

// Represents the detailed therapist summary.
class TherapistSummaryInfoEntity extends Equatable {
  final String id;
  final String name;
  final String? email;
  final String? phoneNumber;

  const TherapistSummaryInfoEntity({
    required this.id,
    required this.name,
    this.email,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [id, name, email];
}

class BookingSlotEntity extends Equatable {
  final String id;
  final String startTime;
  final String endTime;

  const BookingSlotEntity({required this.id, required this.startTime, required this.endTime});

  @override
  List<Object> get props => [id, startTime, endTime];
}

// --- Main Appointment Entity (Represents the FULL object) ---

class AppointmentEntity extends Equatable {
  final String id;
  final String appointmentNo;
  final TherapistSummaryInfoEntity therapist;
  final ClientSummaryInfoEntity user;
  final DateTime bookingDate;
  final int bookingDuration;
  final List<BookingSlotEntity> bookingSlots;
  final SessionType sessionType;
  final AppointmentType appointmentType;
  final BookingStatus bookingStatus;
  final double amount;
  final PaymentStatus paymentStatus;
  final String paymentId;
  final String meetLink;
  final bool priceType;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const AppointmentEntity({
    required this.id,
    required this.appointmentNo,
    required this.therapist,
    required this.user,
    required this.bookingDate,
    required this.bookingDuration,
    required this.bookingSlots,
    required this.sessionType,
    required this.appointmentType,
    required this.bookingStatus,
    required this.amount,
    required this.paymentStatus,
    required this.paymentId,
    required this.meetLink,
    required this.priceType,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, appointmentNo, bookingDate, bookingStatus];
}