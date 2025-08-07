import 'package:therapist/features/master/domain/entities/concern_entity.dart';
import 'package:therapist/features/master/domain/entities/speciality_entity.dart';

import '../../../master/domain/entities/expertise_entity.dart';

class TherapistEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final bool isActive;
  final ProfileDetailsEntity? profileDetails;
  final String educationalQualification;
  // final List<String> educationalQualification;
  final List<ConcernEntity>? concerns;
  final List<ExpertiseEntity>? expertise;
  final List<SpecialityEntity>? specialization;
  final String organization;
  final BankDetailsEntity? bankDetails;
  final PricingEntity? sessionPricing;
  final int otp;
  final String refreshToken;
  final String token;
  final String profileImage;
  final bool liveStatus;



  const TherapistEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.isActive,
    this.profileDetails,
    required this.educationalQualification,
    this.concerns,
    this.expertise,
    this.specialization,
    required this.organization,
    this.bankDetails,
    this.sessionPricing,
    required this.otp,
    required this.refreshToken,
    required this.token,
    required this.profileImage,
    required this.liveStatus,
  });
}

class ProfileDetailsEntity {
  final String gender;
  final String dob;
  final String designation;
  final DateTime experience;
  final List<String> languages;
  final String address;
  final String city;
  final String state;
  final String biography;
  final String googleMeetLink;


  const ProfileDetailsEntity({
    required this.gender,
    required this.dob,
    required this.designation,
    required this.experience,
    required this.languages,
    required this.address,
    required this.city,
    required this.state,
    required this.biography,
    required this.googleMeetLink,

  });
}

class BankDetailsEntity {
  final String accountHolderName;
  final String accountNumber;
  final String bankName;
  final String branchAddress;
  final String ifscCode;

  const BankDetailsEntity({
    required this.accountHolderName,
    required this.accountNumber,
    required this.bankName,
    required this.branchAddress,
    required this.ifscCode,
  });
}

class PricingEntity {
  final Map<String, int> inPerson;
  final Map<String, int> audio;
  final Map<String, int> video;
  final Map<String, int> chat;
  final Map<String, int> preConsultation;


  const PricingEntity({
    required this.inPerson,
    required this.audio,
    required this.video,
    required this.chat,
    required this.preConsultation,
  });
}
