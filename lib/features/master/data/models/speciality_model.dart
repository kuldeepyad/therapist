import 'package:therapist/features/master/domain/entities/speciality_entity.dart';

class SpecialityModel extends SpecialityEntity {
  SpecialityModel({
    required super.id,
    required super.name,
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
    );
  }

  factory SpecialityModel.fromEntity(SpecialityEntity entity) {
    return SpecialityModel(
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
