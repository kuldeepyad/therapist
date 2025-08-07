

class AppointmentDetailsEntity {
  final DetailsEntity appointmentDetails;
  final UserDetailsEntity userDetails;
  final TherapistDetailsEntity therapistDetails;
  // final List<DetailsEntity>? bookingHistory;

  AppointmentDetailsEntity({
    required this.appointmentDetails,
    required this.userDetails,
    required this.therapistDetails,
    // this.bookingHistory,
  });
}

/// Represents the details of an appointment (or booking).
class DetailsEntity {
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

  DetailsEntity({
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
  });
}

/// Represents a booking slot (time window) in an appointment.
class BookingSlotEntity {
  final String scheduleFrom;
  final String scheduleTo;

  BookingSlotEntity({
    required this.scheduleFrom,
    required this.scheduleTo,
  });
}

/// Represents a user’s details.
class UserDetailsEntity {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final UserProfileDetailsEntity? profileDetails;

  UserDetailsEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
     this.profileDetails,
  });
}

/// Represents the profile details for a user.
class UserProfileDetailsEntity {
  final String address;

  UserProfileDetailsEntity({
    required this.address,
  });
}

/// Represents a therapist’s details.
class TherapistDetailsEntity {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final TherapistProfileDetailsEntity profileDetails;
  final String educationalQualification;
  final int sessionTaken;

  TherapistDetailsEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.profileDetails,
    required this.educationalQualification,
    required this.sessionTaken,
  });
}

/// Represents the profile details for a therapist.
class TherapistProfileDetailsEntity {
  final String designation;
  final DateTime experience;
  final String address;
  final String city;
  final String state;

  TherapistProfileDetailsEntity({
    required this.designation,
    required this.experience,
    required this.address,
    required this.city,
    required this.state,
  });
}
