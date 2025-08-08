import 'package:therapist/features/master/data/models/user_type_model.dart';
import 'package:therapist/features/master/domain/entities/concern_entity.dart';

class ConcernModel extends ConcernEntity {
  const ConcernModel({
    required super.id,
    required super.userType,
    required super.name,
    required super.concernImage,
    required super.concernWaterMark,
    required super.description,
    required super.isActive,
    super.createdAt,
    super.updatedAt,
  });

  /// Factory constructor to create a ConcernModel from a JSON map.
  /// It robustly handles null or missing values.
  factory ConcernModel.fromJson(Map<String, dynamic> json) {
    return ConcernModel(
      id: json['_id'] as String? ?? '',
      // Safely parse the nested userType object.
      // If 'userType' is null or missing, an empty UserTypeModel is created.
      userType: UserTypeModel.fromJson(
          json['userType'] as Map<String, dynamic>? ?? {}),
      name: json['name'] as String? ?? '',
      concernImage: json['concernImage'] as String? ?? '',
      concernWaterMark: json['concernWaterMark'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isActive: json['isActive'] as bool? ?? false,
      // Use tryParse for dates to avoid errors on malformed strings.
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? ''),
    );
  }

  /// Method to convert a ConcernModel instance back to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userType': (userType as UserTypeModel).toJson(),
      'name': name,
      'concernImage': concernImage,
      'concernWaterMark': concernWaterMark,
      'description': description,
      'isActive': isActive,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
