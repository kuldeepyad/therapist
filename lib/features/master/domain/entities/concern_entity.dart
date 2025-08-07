import 'package:therapist/features/master/domain/entities/sub_concern_entity.dart';

class ConcernEntity {
  final String id;
  final String userType;
  final String concern;
  final String concernImage;
  final String concernWaterMark;
  final List<SubConcernEntity>? subConcerns;

  const ConcernEntity({
    required this.id,
    required this.userType,
    required this.concern,
    required this.concernImage,
    required this.concernWaterMark,
    this.subConcerns,
  });
}
