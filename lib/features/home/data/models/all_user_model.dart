
import '../../domain/entities/all_user_entity.dart';

class AllUserModel extends AllUserEntity{
  AllUserModel({
    required super.id,
    required  super.name,
  });

  factory AllUserModel.fromJson(Map<String, dynamic> json) {
    return AllUserModel(
      id: json['_id'] ??"",
      name: json['name'] ??"" ,

    );
  }

  factory AllUserModel.fromEntity(AllUserEntity entity) {
    return AllUserModel(
        id: entity.id,
        name: entity.name
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,

    };
  }
}
