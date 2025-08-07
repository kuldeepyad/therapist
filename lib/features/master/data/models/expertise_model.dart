import 'package:therapist/features/master/domain/entities/expertise_entity.dart';

class ExpertiseModel extends ExpertiseEntity {
  ExpertiseModel({
    required super.id,
    required super.name,


  });

  factory ExpertiseModel.fromJson(Map<String, dynamic> json) {
    return ExpertiseModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
    );
  }

  factory ExpertiseModel.fromEntity(ExpertiseEntity entity) {
    return ExpertiseModel(
      id: entity.id,
      name: entity.name,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }

}
