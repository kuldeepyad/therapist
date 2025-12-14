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
    super.gender,
    super.dob,
    required super.languages, // ✅ safe to require
    super.address,
    super.city,
    super.state,
    super.designation,
    super.experience,
    super.biography,
    super.googleMeetLink,
  });

  factory ProfileDetailsModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const ProfileDetailsModel(
        languages: [],
      );
    }

    return ProfileDetailsModel(
      gender: json['gender'] as String?,
      dob: DateTime.tryParse(json['dob']?.toString() ?? ''),
      languages:
      (json['languages'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      designation: json['designation'] as String?,
      experience: DateTime.tryParse(json['experience']?.toString() ?? ''),
      biography: json['biography'] as String?,
      googleMeetLink: json['google_meet_link'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'dob': dob?.toIso8601String(),
    'languages': languages,
    'address': address,
    'city': city,
    'state': state,
    'designation': designation,
    'experience': experience?.toIso8601String(),
    'biography': biography,
    'google_meet_link': googleMeetLink,
  };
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

  static Map<String, bool> _parseAccessType(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data.map((k, v) => MapEntry(k, v == true));
    }
    return {};
  }

  const TherapistModel({
    required super.id,
    required super.therapistNo,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.isActive,
    super.profileImage,
    required super.accessType,
    required super.online,
    required super.status,
    required super.totalEarning,
    required super.token,
    required super.refreshToken,
    required super.profileDetails,
    super.bankDetails,
    required super.sessionPricing,
    required super.sessionTaken,
    required super.concerns,
    required super.expertise,
    required super.specialization,
    super.action,
    required super.commission,
    required super.paymentGatewayFee,
    required super.totalDue,
    required super.totalPaid,
  });

  factory TherapistModel.fromJson(Map<String, dynamic> json) {
    return TherapistModel(
      id: json['_id'] ?? '',
      therapistNo: json['therapist_no'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      isActive: json['isActive'] ?? false,
      profileImage: json['profile_image'],
      accessType: _parseAccessType(json['accesstype']),
      online: json['online'] == true,
      status: TherapistStatus.fromString(json['status']),
      totalEarning: (json['totalEarning'] as num?)?.toDouble() ?? 0,
      token: json['token'] ?? '',
      refreshToken: json['refreshToken'] ?? '',

      profileDetails:
      ProfileDetailsModel.fromJson(json['profile_details']),

      bankDetails: json['bank_details'] != null
          ? BankDetailsModel.fromJson(json['bank_details'])
          : null,

      sessionPricing:
      SessionPricingModel.fromJson(json['sessionPricing']),

      sessionTaken:
      SessionTakenModel.fromJson(json['sessionTaken']),

      concerns: (json['concerns'] as List? ?? [])
          .map((e) => ConcernModel.fromJson(e))
          .toList(),

      expertise: (json['expertise'] as List? ?? [])
          .map((e) => ExpertiseModel.fromJson(e))
          .toList(),

      specialization: (json['specialization'] as List? ?? [])
          .map((e) => SpecialityModel.fromJson(e))
          .toList(),

      action: json['action'] != null
          ? ActionModel.fromJson(json['action'])
          : null,

      commission: (json['commission'] as num?)?.toDouble() ?? 0,
      paymentGatewayFee:
      (json['paymentGatewayFee'] as num?)?.toDouble() ?? 0,
      totalDue: (json['totalDue'] as num?)?.toDouble() ?? 0,
      totalPaid: (json['totalPaid'] as num?)?.toDouble() ?? 0,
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
    Map<String, bool>? accessType,
    bool? online,
    TherapistStatus? status,
    double? totalEarning,
    String? token,
    String? refreshToken,
    ProfileDetailsEntity? profileDetails,
    BankDetailsEntity? bankDetails,
    SessionPricingEntity? sessionPricing,
    SessionTakenEntity? sessionTaken,
    List<ConcernModel>? concerns,
    List<ExpertiseModel>? expertise,
    List<SpecialityModel>? specialization,
    ActionEntity? action,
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
      action: action ?? this.action,
      commission: commission ?? this.commission,
      paymentGatewayFee:
      paymentGatewayFee ?? this.paymentGatewayFee,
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
      'online': online,
      'status': status.name,
      'totalEarning': totalEarning,
      'token': token,
      'refreshToken': refreshToken,

      'profile_details':
      (profileDetails as ProfileDetailsModel).toJson(),

      if (bankDetails != null)
        'bank_details':
        (bankDetails as BankDetailsModel).toJson(),

      'sessionPricing':
      (sessionPricing as SessionPricingModel).toJson(),

      'sessionTaken':
      (sessionTaken as SessionTakenModel).toJson(),

      'concerns':
      concerns.map((e) => (e as ConcernModel).toJson()).toList(),

      'expertise':
      expertise.map((e) => (e as ExpertiseModel).toJson()).toList(),

      'specialization':
      specialization
          .map((e) => (e as SpecialityModel).toJson())
          .toList(),

      if (action != null)
        'action': (action as ActionModel).toJson(),

      'commission': commission,
      'paymentGatewayFee': paymentGatewayFee,
      'totalDue': totalDue,
      'totalPaid': totalPaid,
    };
  }

}

