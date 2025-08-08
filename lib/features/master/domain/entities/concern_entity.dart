import 'package:equatable/equatable.dart';
import 'package:therapist/features/master/domain/entities/user_type_entity.dart';

class ConcernEntity extends Equatable {
  final String id;
  final UserTypeEntity userType;
  final String name;
  final String concernImage;
  final String concernWaterMark;
  final String description;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ConcernEntity({
    required this.id,
    required this.userType,
    required this.name,
    required this.concernImage,
    required this.concernWaterMark,
    required this.description,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    userType,
    name,
    concernImage,
    concernWaterMark,
    description,
    isActive,
    createdAt,
    updatedAt,
  ];
}
