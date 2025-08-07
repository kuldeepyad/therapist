/// Represents the main booking entity.
class AppointmentEntity {
  final String id;
  final String therapistId;
  final DateTime bookingDate;
  final int bookingDuration;
  final List<BookingSlotEntity> bookingSlots;
  final String bookingType;
  final String userId;
  final int bookingStatus;
  final DateTime createdAt;
  final String paymentMode;
  final int paymentStatus;
  final int amount;
  final String paymentId;
  final String orderId;
  final String type;

  final String meetLink;
  final bool isAffordable;

  final String appointmentNo;
  final UserDetailsEntity userDetails;

  const AppointmentEntity({
    required this.id,
    required this.therapistId,
    required this.bookingDate,
    required this.bookingDuration,
    required this.bookingSlots,
    required this.bookingType,
    required this.userId,
    required this.bookingStatus,
    required this.createdAt,
    required this.paymentMode,
    required this.paymentStatus,
    required this.amount,
    required this.paymentId,
    required this.orderId,
    required this.type,
    required this.meetLink,
    required this.isAffordable,
    required this.appointmentNo,
    required this.userDetails,
  });
}

/// Represents an individual booking slot.
class BookingSlotEntity {
  final String mSchdFrom;
  final String mSchdTo;

  const BookingSlotEntity({
    required this.mSchdFrom,
    required this.mSchdTo,
  });
}

/// Represents the therapist details.
class BookingTherapistEntity {
  final String id;
  final String name;
  final UserDetailsEntity profileDetails;
  final String educationalQualification;
  final int sessionTaken;

  const BookingTherapistEntity({
    required this.id,
    required this.name,
    required this.profileDetails,
    required this.educationalQualification,
    required this.sessionTaken,
  });
}

/// Represents the user's  details.
class UserDetailsEntity {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final UserProfileDetailsEntity? userProfileDetails;

  const UserDetailsEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
     this.userProfileDetails,

  });
}

/// Represents the user's profile details.
class UserProfileDetailsEntity {
  final String address;

  const UserProfileDetailsEntity({
    required this.address,
  });
}