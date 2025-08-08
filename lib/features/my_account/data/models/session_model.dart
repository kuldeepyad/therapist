
import '../../domain/entities/session_entity.dart';

class SessionSlotModel extends SessionSlotsEntity {
  SessionSlotModel({
    required super.day,
    super.slots,
  });

  factory SessionSlotModel.fromJson(Map<String, dynamic> json) {
    return SessionSlotModel(
      day: json['day'] as int,
      slots: json['slots'] != null && (json['slots'] as List).isNotEmpty
          ? (json['slots'] as List)
          .map((e) => SlotsModel.fromJson(e as Map<String, dynamic>))
          .toList()
          : null,
    );
  }

  factory SessionSlotModel.fromEntity(SessionSlotsEntity entity) {
    return SessionSlotModel(
        day: entity.day,
        slots: entity.slots
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'slots': slots?.map((slot) {
        if (slot is SlotsModel) {
          return slot.toJson();
        } else {
          return SlotsModel.fromEntity(slot).toJson();
        }
      }).toList(),
    };
  }
}

class SlotsModel extends SlotsEntity {
  SlotsModel(
      {required super.scheduleFrom,
        required super.scheduleTo,
        required super.bookedStatus});

  factory SlotsModel.fromJson(Map<String, dynamic> json) {
    return SlotsModel(
      scheduleFrom: json['m_schd_from'] ?? "",
      scheduleTo: json['m_schd_to'] ?? "",
      bookedStatus: json['m_booked_status'] ?? 0,
    );
  }

  factory SlotsModel.fromEntity(SlotsEntity entity) {
    return SlotsModel(
      scheduleFrom: entity.scheduleFrom,
      scheduleTo: entity.scheduleTo,
      bookedStatus: entity.bookedStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'm_schd_from': scheduleFrom,
      'm_schd_to': scheduleTo,
      'm_booked_status': bookedStatus,
    };
  }
}
