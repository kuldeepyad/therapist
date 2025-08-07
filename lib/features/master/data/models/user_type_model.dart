import 'package:therapist/features/master/domain/entities/user_type_entity.dart';

class UserTypeModel extends UserTypeEntity {
  UserTypeModel({
    required super.id,
    required super.name,
    required super.isActive,

  });

  factory UserTypeModel.fromJson(Map<String, dynamic> json) {
    return UserTypeModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      isActive: json['isActive'] ?? false,
    );
  }

  factory UserTypeModel.fromEntity(UserTypeEntity entity) {
    return UserTypeModel(
      id: entity.id,
      name: entity.name,
      isActive: entity.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'isActive': isActive,
    };
  }

}
