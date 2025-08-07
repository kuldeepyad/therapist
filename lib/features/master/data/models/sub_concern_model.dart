import 'package:therapist/features/master/domain/entities/sub_concern_entity.dart';

class SubConcernModel extends SubConcernEntity {
  SubConcernModel({required super.id, required super.subConcern});

  factory SubConcernModel.fromJson(Map<String, dynamic> json) {
    return SubConcernModel(
      id: json['_id'] ?? "",
      subConcern: json['subConcern'] ?? "",
    );
  }

  factory SubConcernModel.fromEntity(SubConcernEntity entity) {
    return SubConcernModel(
      id: entity.id,
      subConcern: entity.subConcern,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'subConcern': subConcern,
    };
  }
}
