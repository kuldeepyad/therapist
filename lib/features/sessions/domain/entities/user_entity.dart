import 'package:equatable/equatable.dart';

// --- Enums for Type Safety ---

enum UserStatus {
  ongoing,
  completed,
  pending,
  unknown;

  static UserStatus fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'ongoing':
        return ongoing;
      case 'completed':
        return completed;
      case 'pending':
        return pending;
      default:
        return unknown;
    }
  }
}

// --- Sub-Entities for Nested Objects ---

class UserProfileDetailsEntity extends Equatable {
  final String gender;
  final DateTime? dob; // Nullable as it can be missing
  final String address;
  final String city;
  final String state;
  final String? pinCode; // Nullable as it can be missing

  const UserProfileDetailsEntity({
    required this.gender,
    this.dob,
    required this.address,
    required this.city,
    required this.state,
    this.pinCode,
  });

  @override
  List<Object?> get props => [gender, dob, address, city, state, pinCode];
}

class CurrentTherapistEntity extends Equatable {
  final String therapistId;
  final String status;
  final DateTime? updatedAt;
  final double discount;

  const CurrentTherapistEntity({
    required this.therapistId,
    required this.status,
    this.updatedAt,
    required this.discount,
  });

  @override
  List<Object?> get props => [therapistId, status, updatedAt, discount];
}

class SelfDeclarationEntity extends Equatable {
  final bool selfDeclare;

  const SelfDeclarationEntity({required this.selfDeclare});

  @override
  List<Object> get props => [selfDeclare];
}

// --- Main User Entity ---

class UserEntity extends Equatable {
  final String id;
  final String? clientNo;
  final String name;
  final String? email;
  final String? phoneNumber;
  final String? profileImage;
  final bool isActive;
  final bool isFirstTimeUser;
  final double walletAmount;
  final UserStatus? status;
  final bool online;
  final DateTime? lastSeen;
  final String? userType; // An ID string
  final String? idCard;
  final int? sessionCount;
  final double? discount;
  final DateTime createdAt;


  // Nested Objects
  final UserProfileDetailsEntity profileDetails;
  final CurrentTherapistEntity? currentTherapist;
  final SelfDeclarationEntity selfDeclaration;

  // Lists
  final List<String> concerns;
  final List<String> subConcerns;
  final List<CurrentTherapistEntity> previousTherapists;

  const UserEntity({
    required this.id,
    this.clientNo,
    required this.name,
    this.email,
    this.phoneNumber,
    this.profileImage,
    required this.isActive,
    required this.isFirstTimeUser,
    required this.walletAmount,
    this.status,
    required this.online,
    this.lastSeen,
    this.userType,
    this.idCard,
    this.sessionCount,
    this.discount,
    required this.profileDetails,
    this.currentTherapist,
    required this.selfDeclaration,
    required this.concerns,
    required this.subConcerns,
    required this.previousTherapists,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, email];
}