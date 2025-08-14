// IMPORTANT: Make sure to import your entity file.
import '../../domain/entities/user_entity.dart';

// --- Sub-Models for Nested Objects ---

class UserProfileDetailsModel extends UserProfileDetailsEntity {
  const UserProfileDetailsModel({
    required super.gender,
    super.dob,
    required super.address,
    required super.city,
    required super.state,
    super.pinCode,
  });

  factory UserProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserProfileDetailsModel(
      gender: json['gender'] as String? ?? '',
      dob: DateTime.tryParse(json['dob'] as String? ?? ''),
      address: json['address'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      pinCode: json['pinCode'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'dob': dob?.toIso8601String(),
      'address': address,
      'city': city,
      'state': state,
      'pinCode': pinCode,
    };
  }
}

class CurrentTherapistModel extends CurrentTherapistEntity {
  const CurrentTherapistModel({
    required super.therapistId,
    required super.status,
    super.updatedAt,
    required super.discount,
  });

  factory CurrentTherapistModel.fromJson(Map<String, dynamic> json) {
    return CurrentTherapistModel(
      therapistId: json['therapist_id'] as String? ?? '',
      status: json['status'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? ''),
      discount: (json['discount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'therapist_id': therapistId,
      'status': status,
      'updated_at': updatedAt?.toIso8601String(),
      'discount': discount,
    };
  }
}

class SelfDeclarationModel extends SelfDeclarationEntity {
  const SelfDeclarationModel({required super.selfDeclare});

  factory SelfDeclarationModel.fromJson(Map<String, dynamic> json) {
    return SelfDeclarationModel(
      selfDeclare: json['self_declare'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'self_declare': selfDeclare,
    };
  }
}

// --- Main User Model ---

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    super.clientNo,
    required super.name,
    super.email,
    super.phoneNumber,
    super.profileImage,
    required super.isActive,
    required super.isFirstTimeUser,
    required super.walletAmount,
    super.status,
    required super.online,
    super.lastSeen,
    super.userType,
    super.idCard,
    super.sessionCount,
    super.discount,
    required super.profileDetails,
    super.currentTherapist,
    required super.selfDeclaration,
    required super.concerns,
    required super.subConcerns,
    required super.previousTherapists,
    required super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] as String? ?? '',
      clientNo: json['client_no'] as String?,
      name: json['name'] as String? ?? '',
      email: json['email'] as String?,
      phoneNumber: json['phone_number'] as String?,
      profileImage: json['profile_image'] as String?,
      isActive: json['isActive'] as bool? ?? false,
      isFirstTimeUser: json['isFirstTimeUser'] as bool? ?? false,
      walletAmount: (json['wallet_amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] == null
          ? null
          : UserStatus.fromString(json['status'] as String?),
      online: json['online'] as bool? ?? false,
      lastSeen: DateTime.tryParse(json['lastSeen'] as String? ?? ''),
      userType: json['userType'] as String?,
      idCard: json['id_card'] as String?,
      sessionCount: json['sessionCount'] as int?,
      discount: (json['discount'] as num?)?.toDouble(),
      profileDetails: UserProfileDetailsModel.fromJson(
          json['profile_details'] as Map<String, dynamic>? ?? {}),
      currentTherapist: json['current_therapist'] == null
          ? null
          : CurrentTherapistModel.fromJson(
              json['current_therapist'] as Map<String, dynamic>),
      selfDeclaration: SelfDeclarationModel.fromJson(
          json['selfDeclaration'] as Map<String, dynamic>? ?? {}),
      concerns: List<String>.from(json['concerns'] as List? ?? []),
      subConcerns: List<String>.from(json['subConcerns'] as List? ?? []),
      previousTherapists: (json['previous_therapists'] as List<dynamic>? ?? [])
          .map((item) =>
              CurrentTherapistModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'client_no': clientNo,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'profile_image': profileImage,
      'isActive': isActive,
      'isFirstTimeUser': isFirstTimeUser,
      'wallet_amount': walletAmount,
      'status': status?.name,
      'online': online,
      'lastSeen': lastSeen?.toIso8601String(),
      'userType': userType,
      'id_card': idCard,
      'sessionCount': sessionCount,
      'discount': discount,
      'profile_details': (profileDetails as UserProfileDetailsModel).toJson(),
      'current_therapist':
          (currentTherapist as CurrentTherapistModel?)?.toJson(),
      'selfDeclaration': (selfDeclaration as SelfDeclarationModel).toJson(),
      'concerns': concerns,
      'subConcerns': subConcerns,
      'previous_therapists': previousTherapists
          .map((e) => (e as CurrentTherapistModel).toJson())
          .toList(),
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
