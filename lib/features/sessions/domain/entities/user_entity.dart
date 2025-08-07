import '../../../master/domain/entities/concern_entity.dart';
import '../../../master/domain/entities/sub_concern_entity.dart';
import '../../../master/domain/entities/user_type_entity.dart';

class UserEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final double walletAmount;
  final ProfileDetailsEntity? profileDetails;
  final UserTypeEntity? userType;
  final List<ConcernEntity>? concerns;
  final List<SubConcernEntity>? subConcerns;
  final String refreshToken;
  final String accessToken;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.walletAmount,
    this.profileDetails,
    this.userType,
    this.concerns,
    this.subConcerns,
    required this.refreshToken,
    required this.accessToken,
    required this.createdAt,
  });
}

class ProfileDetailsEntity {
  final String gender;
  final String age;
  // final int age;
  final String address;
  final String city;
  final String state;
  final DateTime dob;

  const ProfileDetailsEntity({
    required this.gender,
    required this.age,
    required this.address,
    required this.city,
    required this.state,
    required this.dob,
  });
}
