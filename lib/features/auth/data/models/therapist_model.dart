// therapist_model.dart
import 'package:therapist/features/master/data/models/concern_model.dart';
import 'package:therapist/features/master/data/models/expertise_model.dart';
import 'package:therapist/features/master/data/models/speciality_model.dart';

import '../../../master/domain/entities/concern_entity.dart';
import '../../../master/domain/entities/expertise_entity.dart';
import '../../../master/domain/entities/speciality_entity.dart';
import '../../domain/entities/therapist_entity.dart';

class TherapistModel extends TherapistEntity {
  TherapistModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.role,
    required super.isActive,
    super.profileDetails,
    required super.educationalQualification,
    super.concerns,
    super.expertise,
    super.specialization,
    required super.organization,
    super.bankDetails,
    super.sessionPricing,
    required super.otp,
    required super.refreshToken,
    required super.token,
    required super.profileImage,
    required super.liveStatus,
  });

  factory TherapistModel.fromJson(Map<String, dynamic> json) {
    return TherapistModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",

      phone: json['phone_number'] ?? "",
      profileImage: json['profile_image'] ?? "",

      role: json['role'] ?? "",
      isActive: json['isActive'] ?? false,
      profileDetails: json['profile_details'] != null
          ? ProfileDetailsModel.fromJson(json['profile_details'])
          : null,
      educationalQualification: json['educational_qualification'] ?? "",
      // educationalQualification:       json['educational_qualification'] != null ? List<String>.from(json['educational_qualification']) : [],
      concerns:
          json['concerns'] != null && (json['concerns'] as List).isNotEmpty
              ? (json['concerns'] as List)
                  .map((e) => ConcernModel.fromJson(e as Map<String, dynamic>))
                  .toList()
              : null,
      expertise: json['expertise'] != null &&
              (json['expertise'] as List).isNotEmpty
          ? (json['expertise'] as List)
              .map((e) => ExpertiseModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      specialization: json['specialization'] != null &&
              (json['specialization'] as List).isNotEmpty
          ? (json['specialization'] as List)
              .map((e) => SpecialityModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      organization: json['organization']??"",
      bankDetails: json['bank_details'] != null ? BankDetailsModel.fromJson(json['bank_details']) : null,
      sessionPricing: json['sessionPricing'] != null
          ? PricingModel.fromJson(json['sessionPricing'])
          : null,
      otp: json['otp'] ?? 0,
      refreshToken: json['refreshToken'] ?? "",
      token: json['token'] ?? "",
      liveStatus: json['live_status'] ?? false,
    );
  }

  factory TherapistModel.fromEntity(TherapistEntity entity) {
    return TherapistModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      role: entity.role,
      isActive: entity.isActive,
      profileDetails: entity.profileDetails,
      educationalQualification: entity.educationalQualification,
      concerns: entity.concerns,
      expertise: entity.expertise,
      specialization: entity.specialization,
      organization: entity.organization,
      bankDetails: entity.bankDetails,
      sessionPricing: entity.sessionPricing,
      otp: entity.otp,
      refreshToken: entity.refreshToken,
      token: entity.token,
      profileImage: entity.profileImage,
      liveStatus: entity.liveStatus,

    );
  }



  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone_number': phone,
      'role': role,
      'isActive': isActive,

      'profile_details': (profileDetails as ProfileDetailsModel?)?.toJson(),
      'bank_details': (bankDetails as BankDetailsModel?)?.toJson(),
      'sessionPricing': (sessionPricing as PricingModel?)?.toJson(),

      'educational_qualification': educationalQualification,
      'concerns': concerns?.map((c) {
        if (c is ConcernModel) {
          return c.toJson();
        } else {
          // This part is also good practice, assuming ConcernModel has fromEntity
          return ConcernModel.fromEntity(c).toJson();
        }
      }).toList(),
      'expertise': expertise?.map((e) {
        if (e is ExpertiseModel) {
          return e.toJson();
        } else {
          return ExpertiseModel.fromEntity(e).toJson();
        }
      }).toList(),
      'specialization': specialization?.map((s) {
        if (s is SpecialityModel) {
          return s.toJson();
        } else {
          return SpecialityModel.fromEntity(s).toJson();
        }
      }).toList(),
      'organization': organization,
      'refreshToken': refreshToken,
      'token': token,
      'profile_image': profileImage,
      'live_status': liveStatus,
    };
  }


  // --- NEWLY ADDED copyWith METHOD ---
  TherapistModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role,
    bool? isActive,
    ProfileDetailsEntity? profileDetails,
    String? educationalQualification,
    List<ConcernEntity>? concerns,
    List<ExpertiseEntity>? expertise,
    List<SpecialityEntity>? specialization,
    String? organization,
    BankDetailsEntity? bankDetails,
    PricingEntity? sessionPricing,
    int? otp,
    String? refreshToken,
    String? token,
    String? profileImage,
    bool? liveStatus,
  }) {
    return TherapistModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      profileDetails: profileDetails ?? this.profileDetails,
      educationalQualification: educationalQualification ?? this.educationalQualification,
      concerns: concerns ?? this.concerns,
      expertise: expertise ?? this.expertise,
      specialization: specialization ?? this.specialization,
      organization: organization ?? this.organization,
      bankDetails: bankDetails ?? this.bankDetails,
      sessionPricing: sessionPricing ?? this.sessionPricing,
      otp: otp ?? this.otp,
      refreshToken: refreshToken ?? this.refreshToken,
      token: token ?? this.token,
      profileImage: profileImage ?? this.profileImage,
      liveStatus: liveStatus ?? this.liveStatus,
    );
  }

}

class ProfileDetailsModel extends ProfileDetailsEntity {
  ProfileDetailsModel({
    required super.gender,
    required super.dob,
    required super.designation,
    required super.experience,
    required super.languages,
    required super.address,
    required super.city,
    required super.state,
    required super.biography,
    required super.googleMeetLink,

  });

  factory ProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProfileDetailsModel(
      gender: json['gender'] ?? "",
      dob: json['dob'] ?? "",
      designation: json['designation'] ?? "",
      experience: json['experience'] != null ? DateTime.parse(json['experience']) : DateTime.now(),
      languages: json['languages'] != null ? List<String>.from(json['languages']) : [],
      address: json['address'] ?? " ",
      city: json['city'] ?? " ",
      state: json['state'] ?? " ",
      biography: json['biography'] ?? "",
      googleMeetLink: json['google_meet_link'] ?? " ",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'dob': dob,
      'designation': designation,
      'experience': experience.toIso8601String(),
      'languages': languages,
      'address': address,
      'city': city,
      'state': state,
      'biography': biography,
      'google_meet_link': googleMeetLink,

    };
  }
}

class BankDetailsModel extends BankDetailsEntity {
  BankDetailsModel({
    required super.accountHolderName,
    required super.accountNumber,
    required super.bankName,
    required super.branchAddress,
    required super.ifscCode,
  });

  factory BankDetailsModel.fromJson(Map<String, dynamic> json) {
    return BankDetailsModel(
      accountHolderName: json['account_holder_name'] ?? "",
      accountNumber: json['account_number'] ?? "",
      bankName: json['bank_name'] ?? "",
      branchAddress: json['branch_address'] ?? "",
      ifscCode: json['ifsc_code'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account_holder_name': accountHolderName,
      'account_number': accountNumber,
      'bank_name': bankName,
      'branch_address': branchAddress,
      'ifsc_code': ifscCode,
    };
  }
}

class PricingModel extends PricingEntity {
  PricingModel({
    required super.inPerson,
    required super.audio,
    required super.video,
    required super.chat,
    required super.preConsultation,
  });

  factory PricingModel.fromJson(Map<String, dynamic> json) {
    return PricingModel(
      inPerson: Map<String, int>.from(json['in_person'] ?? {}),
      audio: Map<String, int>.from(json['audio'] ?? {}),
      video: Map<String, int>.from(json['video'] ?? {}),
      chat: Map<String, int>.from(json['chat'] ?? {}),
      preConsultation: Map<String, int>.from(json['preconsultation'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'in_person': inPerson,
      'audio': audio,
      'video': video,
      'chat': chat,
      'preconsultation': preConsultation,
    };
  }
}
