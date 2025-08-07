import 'package:therapist/features/master/data/models/sub_concern_model.dart';
import 'package:therapist/features/master/domain/entities/concern_entity.dart';

class ConcernModel extends ConcernEntity {
  ConcernModel({
    required super.id,
    required super.userType,
    required super.concern,
    required super.concernImage,
    required super.concernWaterMark,
    super.subConcerns,
  });

  /// Creates a ConcernModel from a JSON map.
  factory ConcernModel.fromJson(Map<String, dynamic> json) {
    return ConcernModel(
      id: json['_id'] ?? "",
      userType: json['userType'] ?? "",
      concern: json['concern'] ?? "",
      concernImage: json['concernImage'] ?? "",
      concernWaterMark: json['concernWaterMark'] ?? "",
      subConcerns: json['subConcerns'] != null && (json['subConcerns'] as List).isNotEmpty
          ? (json['subConcerns'] as List)
              .map((e) => SubConcernModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  /// Creates a ConcernModel from a ConcernEntity.
  factory ConcernModel.fromEntity(ConcernEntity entity) {
    return ConcernModel(
      id: entity.id,
      userType: entity.userType,
      concern: entity.concern,
      concernImage: entity.concernImage,
      concernWaterMark: entity.concernWaterMark,
      subConcerns: entity.subConcerns,
    );
  }

  /// Converts the ConcernModel into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userType': userType,
      'concern': concern,
      'concernImage': concernImage,
      'concernWaterMark': concernWaterMark,
      'subConcerns': subConcerns?.map((sc) {
        if (sc is SubConcernModel) {
          return sc.toJson();
        } else {
          return SubConcernModel.fromEntity(sc).toJson();
        }
      }).toList(),
    };
  }
}
