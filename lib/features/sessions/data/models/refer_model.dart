
import '../../domain/entities/refer_entity.dart';

class ReferModel extends ReferEntity {
  ReferModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.sessionNoteStatus,
    required super.notes,
    required super.referralId,
    required super.type,
    required super.referredTo

  });

  factory ReferModel.fromJson(Map<String, dynamic> json) {
    return ReferModel(
      id: json['clientId'] ?? "",
      name: json['clientName'] ?? "",
      phone: json['phoneNumber'] ?? "",
      sessionNoteStatus:json['sessionNoteStatus'] ?? "",
      notes: json['notes'] ?? "",
      referralId: json['referralId'] ?? "",
      type: json['type'] ?? "",
      referredTo:(json['referredTo'] as List).map((referredTo) => ReferToModel.fromJson(referredTo)).toList(),

    );
  }

  factory ReferModel.fromEntity(ReferEntity entity) {
    return ReferModel(
      id: entity.id,
      name: entity.name,
      phone: entity.phone,
      sessionNoteStatus: entity.sessionNoteStatus,
      notes: entity.notes,
      referralId: entity.referralId,
      type: entity.type,
      referredTo: entity.referredTo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'clientId': id,
      'clientName': name,
      'phoneNumber': phone,
      'sessionNoteStatus': sessionNoteStatus,
      'notes': notes,
      'referralId': referralId,
      'type': type,
      'referredTo': referredTo,
    };
  }
}

class ReferToModel extends ReferToEntity {
  ReferToModel({
    required super.name,
    required super.concern,
    required super.gender,
    required super.referralStatus,

  });

  factory ReferToModel.fromJson(Map<String, dynamic> json) {
    return ReferToModel(
      name: json['therapistName'] ?? "",
      concern: json['concern'] ?? "",
      gender: json['gender'] ?? "",
      referralStatus: json['referralStatus'] ?? "",

    );
  }



  Map<String, dynamic> toJson() {
    return {
      'therapistName': name,
      'concern': concern,
      'gender': gender,
      'referralStatus': referralStatus,

    };
  }
}



