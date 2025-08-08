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
  final String gender;
  final DateTime dob;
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

  @override
  List<Object?> get props => [gender, dob, designation, experience, languages, address, city, state, biography, googleMeetLink];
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
  final String profileImage;
  final List<String> accessType;
  final String educationalQualification;
  final String organization;
  final bool online;
  final TherapistStatus status;
  final double totalEarning;
  final String token;
  final String refreshToken;

  // Nested Details
  final ProfileDetailsEntity profileDetails;
  final BankDetailsEntity bankDetails;
  final SessionPricingEntity sessionPricing;
  final SessionTakenEntity sessionTaken;
  final List<ConcernEntity> concerns;
  final List<ExpertiseEntity> expertise;
  final List<SpecialityEntity> specialization;

  // NEWLY ADDED FIELDS
  final ActionEntity action;
  final double commission;
  final double paymentGatewayFee;
  final double totalDue;
  final double totalPaid;

  const TherapistEntity({
    required this.id,
    required this.therapistNo,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.isActive,
    required this.profileImage,
    required this.accessType,
    required this.educationalQualification,
    required this.organization,
    required this.online,
    required this.status,
    required this.totalEarning,
    required this.token,
    required this.refreshToken,
    required this.profileDetails,
    required this.bankDetails,
    required this.sessionPricing,
    required this.sessionTaken,
    required this.concerns,
    required this.expertise,
    required this.specialization,
    // NEWLY ADDED FIELDS
    required this.action,
    required this.commission,
    required this.paymentGatewayFee,
    required this.totalDue,
    required this.totalPaid,
  });

  @override
  List<Object> get props => [
    id,
    name,
    email,
    profileDetails,
    bankDetails,
    // NEWLY ADDED PROPS
    action,
    commission,
    totalDue,
    totalPaid,
  ];
}