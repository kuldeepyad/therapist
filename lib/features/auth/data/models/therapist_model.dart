import 'package:therapist/features/master/data/models/concern_model.dart';
import 'package:therapist/features/master/data/models/expertise_model.dart';
import 'package:therapist/features/master/data/models/speciality_model.dart';

import '../../domain/entities/therapist_entity.dart';

// --- Sub-Models ---

// NEW: Model for the 'action' object
class ActionModel extends ActionEntity {
  const ActionModel({required super.isLiveChat});

  factory ActionModel.fromJson(Map<String, dynamic> json) {
    return ActionModel(
      isLiveChat: json['isLiveChat'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isLiveChat': isLiveChat,
    };
  }
}

class ProfileDetailsModel extends ProfileDetailsEntity {
  const ProfileDetailsModel({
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
      gender: json['gender'] as String? ?? '',
      dob: DateTime.tryParse(json['dob'] as String? ?? '') ?? DateTime.now(),
      designation: json['designation'] as String? ?? '',
      experience: DateTime.tryParse(json['experience'] as String? ?? '') ??
          DateTime.now(),
      languages: List<String>.from(json['languages'] as List? ?? []),
      address: json['address'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      biography: json['biography'] as String? ?? '',
      googleMeetLink: json['google_meet_link'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'dob': dob.toIso8601String(),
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
  const BankDetailsModel({
    required super.accountHolderName,
    required super.accountNumber,
    required super.bankName,
    required super.branchAddress,
    required super.ifscCode,
  });

  factory BankDetailsModel.fromJson(Map<String, dynamic> json) {
    return BankDetailsModel(
      accountHolderName: json['account_holder_name'] as String? ?? '',
      accountNumber: json['account_number'] as String? ?? '',
      bankName: json['bank_name'] as String? ?? '',
      branchAddress: json['branch_address'] as String? ?? '',
      ifscCode: json['ifsc_code'] as String? ?? '',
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

class SessionTypePricingModel extends SessionTypePricingEntity {
  const SessionTypePricingModel({
    required super.priceFor30Min,
    required super.priceFor50Min,
    required super.priceFor60Min,
  });

  factory SessionTypePricingModel.fromJson(Map<String, dynamic> json) {
    return SessionTypePricingModel(
      priceFor30Min: (json['30'] as num?)?.toDouble() ?? 0.0,
      priceFor50Min: (json['50'] as num?)?.toDouble() ?? 0.0,
      priceFor60Min: (json['60'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '30': priceFor30Min,
      '50': priceFor50Min,
      '60': priceFor60Min,
    };
  }
}

class ChatPricingModel extends ChatPricingEntity {
  const ChatPricingModel({required super.perMin});

  factory ChatPricingModel.fromJson(Map<String, dynamic> json) {
    return ChatPricingModel(
      perMin: (json['per_min'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'per_min': perMin,
    };
  }
}

class SessionPricingModel extends SessionPricingEntity {
  const SessionPricingModel({
    required super.inPerson,
    required super.online,
    required super.chat,
  });

  factory SessionPricingModel.fromJson(Map<String, dynamic> json) {
    return SessionPricingModel(
      inPerson: SessionTypePricingModel.fromJson(
          json['in_person'] as Map<String, dynamic>? ?? {}),
      online: SessionTypePricingModel.fromJson(
          json['online'] as Map<String, dynamic>? ?? {}),
      chat: ChatPricingModel.fromJson(
          json['chat'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'in_person': (inPerson as SessionTypePricingModel).toJson(),
      'online': (online as SessionTypePricingModel).toJson(),
      'chat': (chat as ChatPricingModel).toJson(),
    };
  }
}

class SessionTakenModel extends SessionTakenEntity {
  const SessionTakenModel({
    required super.session,
    required super.total,
    required super.affordable,
    required super.preconsultation,
  });

  factory SessionTakenModel.fromJson(Map<String, dynamic> json) {
    return SessionTakenModel(
      session: json['session'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      affordable: json['affordable'] as int? ?? 0,
      preconsultation: json['preconsultation'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'session': session,
      'total': total,
      'affordable': affordable,
      'preconsultation': preconsultation,
    };
  }
}

// --- Main Therapist Model ---
class TherapistModel extends TherapistEntity {
  const TherapistModel({
    required super.id,
    required super.therapistNo,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.isActive,
    required super.profileImage,
    required super.accessType,
    required super.educationalQualification,
    required super.organization,
    required super.online,
    required super.status,
    required super.totalEarning,
    required super.token,
    required super.refreshToken,
    required super.profileDetails,
    required super.bankDetails,
    required super.sessionPricing,
    required super.sessionTaken,
    required super.concerns,
    required super.expertise,
    required super.specialization,
    // NEWLY ADDED
    required super.action,
    required super.commission,
    required super.paymentGatewayFee,
    required super.totalDue,
    required super.totalPaid,
  });

  factory TherapistModel.fromJson(Map<String, dynamic> json) {
    List<T> _parseList<T>(
        String key, T Function(Map<String, dynamic>) fromJson) {
      final list = json[key] as List<dynamic>? ?? [];
      return list
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();
    }

    return TherapistModel(
      id: json['_id'] as String? ?? '',
      therapistNo: json['therapist_no'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      isActive: json['isActive'] as bool? ?? false,
      profileImage: json['profile_image'] as String? ?? '',
      accessType: List<String>.from(json['accesstype'] as List? ?? []),
      educationalQualification:
          json['educational_qualification'] as String? ?? '',
      organization: json['organization'] as String? ?? '',
      online: json['online'] as bool? ?? false,
      status: TherapistStatus.fromString(json['status'] as String?),
      totalEarning: (json['totalEarning'] as num?)?.toDouble() ?? 0.0,
      token: json['token'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? '',
      profileDetails: ProfileDetailsModel.fromJson(
          json['profile_details'] as Map<String, dynamic>? ?? {}),
      bankDetails: BankDetailsModel.fromJson(
          json['bank_details'] as Map<String, dynamic>? ?? {}),
      sessionPricing: SessionPricingModel.fromJson(
          json['sessionPricing'] as Map<String, dynamic>? ?? {}),
      sessionTaken: SessionTakenModel.fromJson(
          json['sessionTaken'] as Map<String, dynamic>? ?? {}),
      concerns: _parseList('concerns', (item) => ConcernModel.fromJson(item)),
      expertise:
          _parseList('expertise', (item) => ExpertiseModel.fromJson(item)),
      specialization: _parseList(
          'specialization', (item) => SpecialityModel.fromJson(item)),

      // NEWLY ADDED PARSING LOGIC
      action:
          ActionModel.fromJson(json['action'] as Map<String, dynamic>? ?? {}),
      commission: (json['commission'] as num?)?.toDouble() ?? 0.0,
      paymentGatewayFee: (json['paymentGatewayFee'] as num?)?.toDouble() ?? 0.0,
      totalDue: (json['totalDue'] as num?)?.toDouble() ?? 0.0,
      totalPaid: (json['totalPaid'] as num?)?.toDouble() ?? 0.0,
    );
  }

  TherapistModel copyWith({
    String? id,
    String? therapistNo,
    String? name,
    String? email,
    String? phoneNumber,
    bool? isActive,
    String? profileImage,
    List<String>? accessType,
    String? educationalQualification,
    String? organization,
    bool? online,
    TherapistStatus? status,
    double? totalEarning,
    String? token,
    String? refreshToken,
    ProfileDetailsModel? profileDetails,
    BankDetailsModel? bankDetails,
    SessionPricingModel? sessionPricing,
    SessionTakenModel? sessionTaken,
    List<ConcernModel>? concerns,
    List<ExpertiseModel>? expertise,
    List<SpecialityModel>? specialization,
    // NEWLY ADDED
    ActionModel? action,
    double? commission,
    double? paymentGatewayFee,
    double? totalDue,
    double? totalPaid,
  }) {
    return TherapistModel(
      id: id ?? this.id,
      therapistNo: therapistNo ?? this.therapistNo,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isActive: isActive ?? this.isActive,
      profileImage: profileImage ?? this.profileImage,
      accessType: accessType ?? this.accessType,
      educationalQualification:
          educationalQualification ?? this.educationalQualification,
      organization: organization ?? this.organization,
      online: online ?? this.online,
      status: status ?? this.status,
      totalEarning: totalEarning ?? this.totalEarning,
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      profileDetails: profileDetails ?? this.profileDetails,
      bankDetails: bankDetails ?? this.bankDetails,
      sessionPricing: sessionPricing ?? this.sessionPricing,
      sessionTaken: sessionTaken ?? this.sessionTaken,
      concerns: concerns ?? this.concerns,
      expertise: expertise ?? this.expertise,
      specialization: specialization ?? this.specialization,
      // NEWLY ADDED
      action: action ?? this.action,
      commission: commission ?? this.commission,
      paymentGatewayFee: paymentGatewayFee ?? this.paymentGatewayFee,
      totalDue: totalDue ?? this.totalDue,
      totalPaid: totalPaid ?? this.totalPaid,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'therapist_no': therapistNo,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'isActive': isActive,
      'profile_image': profileImage,
      'accesstype': accessType,
      'educational_qualification': educationalQualification,
      'organization': organization,
      'online': online,
      'status': status.name,
      'totalEarning': totalEarning,
      'token': token,
      'refreshToken': refreshToken,
      'profile_details': (profileDetails as ProfileDetailsModel).toJson(),
      'bank_details': (bankDetails as BankDetailsModel).toJson(),
      'sessionPricing': (sessionPricing as SessionPricingModel).toJson(),
      'sessionTaken': (sessionTaken as SessionTakenModel).toJson(),
      'concerns': concerns.map((e) => (e as ConcernModel).toJson()).toList(),
      'expertise':
          expertise.map((e) => (e as ExpertiseModel).toJson()).toList(),
      'specialization':
          specialization.map((e) => (e as SpecialityModel).toJson()).toList(),
      // NEWLY ADDED
      'action': (action as ActionModel).toJson(),
      'commission': commission,
      'paymentGatewayFee': paymentGatewayFee,
      'totalDue': totalDue,
      'totalPaid': totalPaid,
    };
  }
}
