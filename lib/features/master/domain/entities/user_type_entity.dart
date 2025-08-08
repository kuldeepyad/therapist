import 'package:equatable/equatable.dart';

class UserTypeEntity extends Equatable {
  final String id;
  final String ageGroup;

  const UserTypeEntity({
    required this.id,
    required this.ageGroup,
  });

  @override
  List<Object> get props => [id, ageGroup];
}
