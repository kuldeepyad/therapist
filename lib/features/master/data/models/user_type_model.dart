import 'package:therapist/features/master/domain/entities/user_type_entity.dart';

class UserTypeModel extends UserTypeEntity {
  const UserTypeModel({
    required super.id,
    required super.ageGroup,
  });

  factory UserTypeModel.fromJson(Map<String, dynamic> json) {
    return UserTypeModel(
      id: json['_id'] as String? ?? '',
      ageGroup: json['agegroup'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'agegroup': ageGroup,
    };
  }
}
