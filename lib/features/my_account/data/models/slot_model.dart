
import '../../domain/entities/slot_entity.dart';

class SlotModel extends SlotEntity {
  const SlotModel({
    required super.id,
    required super.therapistId,
    required super.dayOfWeek,
    required super.startTime,
    required super.endTime,
    required super.sessionType,
    required super.appointmentType,
    required super.isBooked,
    super.createdAt,
    super.updatedAt,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['_id'] as String? ?? '',
      therapistId: json['therapist'] as String? ?? '',
      // The `dayOfWeek` value inside the slot object itself also uses the 0-6 index.
      dayOfWeek: DayOfWeek.fromApiInt(json['dayOfWeek'] as int?),
      startTime: json['startTime'] as String? ?? '',
      endTime: json['endTime'] as String? ?? '',
      sessionType: SessionType.fromString(json['sessionType'] as String?),
      appointmentType:
      AppointmentType.fromString(json['appointmentType'] as String?),
      isBooked: json['isBooked'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? ''),
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'therapist': therapistId,
      // CORRECTED: Use .index directly, which is 0 for Sunday, 1 for Monday, etc.
      'dayOfWeek': dayOfWeek.index,
      'startTime': startTime,
      'endTime': endTime,
      'sessionType': sessionType.name,
      'appointmentType': appointmentType.name,
      'isBooked': isBooked,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}