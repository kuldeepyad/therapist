import 'package:equatable/equatable.dart';
import 'package:therapist/features/master/domain/entities/concern_entity.dart';
import 'package:therapist/features/master/domain/entities/expertise_entity.dart';
import 'package:therapist/features/master/domain/entities/speciality_entity.dart';

// --- Enums for Type Safety ---

enum TherapistStatus {
  available,
  away,
  offline,
  unknown;

  static TherapistStatus fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'available':
        return available;
      case 'away':
        return away;
      case 'offline':
        return offline;
      default:
        return unknown;
    }
  }
}

// --- Sub-Entities ---

// NEW: Entity for the 'action' object
class ActionEntity extends Equatable {
  final bool isLiveChat;

  const ActionEntity({required this.isLiveChat});

  @override
  List<Object> get props => [isLiveChat];
}

class ProfileDetailsEntity extends Equatable {
  final String? gender;
  final DateTime? dob;
  final List<String> languages;
  final String? address;
  final String? city;
  final String? state;

  final String? designation;
  final DateTime? experience;
  final String? biography;
  final String? googleMeetLink;

  const ProfileDetailsEntity({
     this.gender,
     this.dob,
    required this.languages,
     this.address,
     this.city,
     this.state,
     this.designation,
     this.experience,
     this.biography,
     this.googleMeetLink,
  });

  @override
  List<Object?> get props => [
    gender,
    dob,
    languages,
    address,
    city,
    state,
    designation,
    experience,
    biography,
    googleMeetLink,
  ];
}


class BankDetailsEntity extends Equatable {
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

  @override
  List<Object> get props => [accountHolderName, accountNumber, bankName, branchAddress, ifscCode];
}

class SessionTypePricingEntity extends Equatable {
  final double priceFor30Min;
  final double priceFor50Min;
  final double priceFor60Min;

  const SessionTypePricingEntity({
    required this.priceFor30Min,
    required this.priceFor50Min,
    required this.priceFor60Min,
  });

  @override
  List<Object> get props => [priceFor30Min, priceFor50Min, priceFor60Min];
}

class ChatPricingEntity extends Equatable {
  final double perMin;

  const ChatPricingEntity({required this.perMin});

  @override
  List<Object> get props => [perMin];
}

class SessionPricingEntity extends Equatable {
  final SessionTypePricingEntity inPerson;
  final SessionTypePricingEntity online;
  final ChatPricingEntity chat;

  const SessionPricingEntity({
    required this.inPerson,
    required this.online,
    required this.chat,
  });

  @override
  List<Object> get props => [inPerson, online, chat];
}

class SessionTakenEntity extends Equatable {
  final int session;
  final int total;
  final int affordable;
  final int preconsultation;

  const SessionTakenEntity({
    required this.session,
    required this.total,
    required this.affordable,
    required this.preconsultation,
  });

  @override
  List<Object> get props => [session, total, affordable, preconsultation];
}

// --- Main Therapist Entity ---
class TherapistEntity extends Equatable {
  final String id;
  final String therapistNo;
  final String name;
  final String email;
  final String phoneNumber;
  final bool isActive;

  // API DOES NOT ALWAYS SEND THIS
  final String? profileImage;

  /// FIXED: API sends OBJECT not List
  final Map<String, bool> accessType;

  final bool online;
  final TherapistStatus status;

  final double totalEarning;
  final double commission;
  final double paymentGatewayFee;
  final double totalDue;
  final double totalPaid;

  final String token;
  final String refreshToken;

  // Nested
  final ProfileDetailsEntity profileDetails;
  final BankDetailsEntity? bankDetails; // OPTIONAL
  final SessionPricingEntity sessionPricing;
  final SessionTakenEntity sessionTaken;

  final List<ConcernEntity> concerns;
  final List<ExpertiseEntity> expertise;
  final List<SpecialityEntity> specialization;

  final ActionEntity? action; // OPTIONAL

  const TherapistEntity({
    required this.id,
    required this.therapistNo,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.isActive,
    this.profileImage,
    required this.accessType,
    required this.online,
    required this.status,
    required this.totalEarning,
    required this.commission,
    required this.paymentGatewayFee,
    required this.totalDue,
    required this.totalPaid,
    required this.token,
    required this.refreshToken,
    required this.profileDetails,
    this.bankDetails,
    required this.sessionPricing,
    required this.sessionTaken,
    required this.concerns,
    required this.expertise,
    required this.specialization,
    this.action,
  });

  @override
  List<Object?> get props => [
    id,
    therapistNo,
    name,
    email,
    phoneNumber,
    isActive,
    profileImage,
    accessType,
    online,
    status,
    totalEarning,
    commission,
    totalDue,
    totalPaid,
    profileDetails,
    bankDetails,
    sessionPricing,
    sessionTaken,
    concerns,
    expertise,
    specialization,
    action,
  ];
}
