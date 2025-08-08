import 'package:equatable/equatable.dart';

// --- Enums for Type Safety ---

/// Represents the day of the week, ordered to match the API's 0-based index.
enum DayOfWeek {
  sunday,   // Index 0
  monday,   // Index 1
  tuesday,  // Index 2
  wednesday,// Index 3
  thursday, // Index 4
  friday,   // Index 5
  saturday, // Index 6
  unknown;

  /// Maps an integer from the API (0=Sun, 1=Mon...) to the enum.
  static DayOfWeek fromApiInt(int? dayIndex) {
    // Check if the index is valid for our enum values (excluding 'unknown').
    if (dayIndex != null && dayIndex >= 0 && dayIndex < 7) {
      return DayOfWeek.values[dayIndex];
    }
    return unknown;
  }
}

/// Represents the modality of the session.
enum SessionType {
  online,
  in_person,
  unknown;

  static SessionType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'online':
        return online;
      case 'in_person':
      case 'in-person':
        return in_person;
      default:
        return unknown;
    }
  }
}

/// Represents the category of the appointment.
enum AppointmentType {
  affordable,
  preconsultation,
  session,
  unknown;

  static AppointmentType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'affordable':
        return affordable;
      case 'preconsultation':
        return preconsultation;
      case 'session':
        return session;
      default:
        return unknown;
    }
  }
}

class SlotEntity extends Equatable {
  final String id;
  final String therapistId;
  final DayOfWeek dayOfWeek;
  final String startTime;
  final String endTime;
  final SessionType sessionType;
  final AppointmentType appointmentType;
  final bool isBooked;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SlotEntity({
    required this.id,
    required this.therapistId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.sessionType,
    required this.appointmentType,
    required this.isBooked,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    therapistId,
    dayOfWeek,
    startTime,
    endTime,
    sessionType,
    appointmentType,
    isBooked,
  ];
}



