import 'package:therapist/features/master/domain/entities/state_entity.dart';

class StateModel extends StateEntity {
  StateModel({
    required super.id,
    required super.name,
    required super.location,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      id: json['state_id'] ?? 0,
      name: json['state_name'] ?? "",
      location: json['location'] ?? "",
    );
  }

  factory StateModel.fromEntity(StateEntity entity) {
    return StateModel(
      id: entity.id,
      name: entity.name,
      location: entity.location,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'state_id': id,
      'state_name': name,
      'location': location,
    };
  }
}
