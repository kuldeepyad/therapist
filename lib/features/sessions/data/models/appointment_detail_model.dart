
import '../../domain/entities/appointment_detail_entity.dart';

/// Model for the complete booking response.
class AppointmentDetailsModel extends AppointmentDetailsEntity {
  AppointmentDetailsModel({
    required super.appointmentDetails,
    required super.userDetails,
    required super.therapistDetails,
    // super.bookingHistory,
  });

  factory AppointmentDetailsModel.fromJson(Map<String, dynamic> json) {
    return AppointmentDetailsModel(
      appointmentDetails: DetailsModel.fromJson(
          json['appointmentDetails'] as Map<String, dynamic>),
      userDetails: UserDetailsModel.fromJson(
          json['userDetails'] as Map<String, dynamic>),
      therapistDetails: TherapistDetailsModel.fromJson(
          json['therapistDetails'] as Map<String, dynamic>),
      // bookingHistory: json['bookingHistory'] != null
      //     ? (json['bookingHistory'] as List)
      //     .map((e) => DetailsModel.fromJson(
      //     e as Map<String, dynamic>))
      //     .toList()
      //     : null,
    );
  }

  factory AppointmentDetailsModel.fromEntity(AppointmentDetailsEntity entity) {
    return AppointmentDetailsModel(
      appointmentDetails:
      DetailsModel.fromEntity(entity.appointmentDetails),
      userDetails: UserDetailsModel.fromEntity(entity.userDetails),
      therapistDetails:
      TherapistDetailsModel.fromEntity(entity.therapistDetails),
      // bookingHistory: entity.bookingHistory
      //     ?.map((e) => DetailsModel.fromEntity(e))
      //     .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appointmentDetails':
      (appointmentDetails is DetailsModel)
          ? (appointmentDetails as DetailsModel).toJson()
          : DetailsModel.fromEntity(appointmentDetails).toJson(),
      'userDetails': (userDetails is UserDetailsModel)
          ? (userDetails as UserDetailsModel).toJson()
          : UserDetailsModel.fromEntity(userDetails).toJson(),
      'therapistDetails': (therapistDetails is TherapistDetailsModel)
          ? (therapistDetails as TherapistDetailsModel).toJson()
          : TherapistDetailsModel.fromEntity(therapistDetails).toJson(),
      // 'bookingHistory': bookingHistory?.map((e) {
      //   if (e is DetailsModel) {
      //     return e.toJson();
      //   }
      //   return DetailsModel.fromEntity(e).toJson();
      // }).toList(),
    };
  }
}

/// Model for appointment details.
class DetailsModel extends DetailsEntity {
  DetailsModel({
    required super.id,
    required super.therapistId,
    required super.bookingDate,
    required super.bookingDuration,
    required super.bookingSlots,
    required super.bookingType,
    required super.userId,
    required super.bookingStatus,
    required super.createdAt,
    required super.paymentMode,
    required super.paymentStatus,
    required super.amount,
    required super.paymentId,
    required super.orderId,
    required super.type,
    required super.meetLink,
    required super.isAffordable,
    required super.appointmentNo,
  });

  factory DetailsModel.fromJson(Map<String, dynamic> json) {
    return DetailsModel(
      id: json['_id'] ??"",
      therapistId: json['therapist_id'] ??"",
      bookingDate: DateTime.parse(json['booking_date'] ??""),
      bookingDuration: json['booking_duration'] as int,
      bookingSlots: json['booking_slots'] != null
          ? (json['booking_slots'] as List)
          .map((e) =>
          BookingSlotModel.fromJson(e as Map<String, dynamic>))
          .toList()
          : <BookingSlotEntity>[],
      bookingType: json['booking_type'] ??"",
      userId: json['user_id'] ??"",
      bookingStatus: json['booking_status'] as int,
      createdAt: DateTime.parse(json['created_at'] ??""),
      paymentMode: json['payment_mode'] ??"",
      paymentStatus: json['payment_status'] as int,
      amount: json['amount'] as int,
      paymentId: json['payment_id'] ??"",
      orderId: json['order_id'] ??"",
      type: json['type'] ??"",
      meetLink: json['meet_link'] ?? "",
      isAffordable: json['price_type'] ?? false,
      appointmentNo: json['appointment_no'] ??"",
    );
  }

  factory DetailsModel.fromEntity(DetailsEntity entity) {
    return DetailsModel(
      id: entity.id,
      therapistId: entity.therapistId,
      bookingDate: entity.bookingDate,
      bookingDuration: entity.bookingDuration,
      bookingSlots: entity.bookingSlots
          .map((slot) => BookingSlotModel.fromEntity(slot))
          .toList(),
      bookingType: entity.bookingType,
      userId: entity.userId,
      bookingStatus: entity.bookingStatus,
      createdAt: entity.createdAt,
      paymentMode: entity.paymentMode,
      paymentStatus: entity.paymentStatus,
      amount: entity.amount,
      paymentId: entity.paymentId,
      orderId: entity.orderId,
      type: entity.type,
      meetLink: entity.meetLink,
      isAffordable: entity.isAffordable,
      appointmentNo: entity.appointmentNo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'therapist_id': therapistId,
      'booking_date': bookingDate.toIso8601String(),
      'booking_duration': bookingDuration,
      'booking_slots': bookingSlots.map((slot) {
        if (slot is BookingSlotModel) {
          return slot.toJson();
        }
        return BookingSlotModel.fromEntity(slot).toJson();
      }).toList(),
      'booking_type': bookingType,
      'user_id': userId,
      'booking_status': bookingStatus,
      'created_at': createdAt.toIso8601String(),
      'payment_mode': paymentMode,
      'payment_status': paymentStatus,
      'amount': amount,
      'payment_id': paymentId,
      'order_id': orderId,
      'type': type,
    };
  }
}
/// Model for a booking slot.
class BookingSlotModel extends BookingSlotEntity {
  BookingSlotModel({
    required super.scheduleFrom,
    required super.scheduleTo,
  });

  factory BookingSlotModel.fromJson(Map<String, dynamic> json) {
    return BookingSlotModel(
      scheduleFrom: json['m_schd_from'] ??"",
      scheduleTo: json['m_schd_to'] ??"",
    );
  }

  factory BookingSlotModel.fromEntity(BookingSlotEntity entity) {
    return BookingSlotModel(
      scheduleFrom: entity.scheduleFrom,
      scheduleTo: entity.scheduleTo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'm_schd_from': scheduleFrom,
      'm_schd_to': scheduleTo,
    };
  }
}


/// Model for user details.
class UserDetailsModel extends UserDetailsEntity {
  UserDetailsModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.profileDetails,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      id: json['_id'] ??"",
      name: json['name'] ??"",
      email: json['email'] ??"",
      phoneNumber: json['phone_number'] ??"",
      profileDetails:
      json['profile_details'] != null
    ? UserProfileDetailsModel.fromJson(json['profile_details'])
        : null,
    );
  }

  factory UserDetailsModel.fromEntity(UserDetailsEntity entity) {
    return UserDetailsModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      profileDetails:
      UserProfileDetailsModel.fromEntity(entity.profileDetails!),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'profile_details': (profileDetails is UserProfileDetailsModel)
          ? (profileDetails as UserProfileDetailsModel).toJson()
          : UserProfileDetailsModel.fromEntity(profileDetails!).toJson(),
    };
  }
}
/// Model for user profile details.
class UserProfileDetailsModel extends UserProfileDetailsEntity {
  UserProfileDetailsModel({required super.address});

  factory UserProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserProfileDetailsModel(
      address: json['address'] ??"",
    );
  }

  factory UserProfileDetailsModel.fromEntity(UserProfileDetailsEntity entity) {
    return UserProfileDetailsModel(address: entity.address);
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
    };
  }
}


/// Model for therapist details.
class TherapistDetailsModel extends TherapistDetailsEntity {
  TherapistDetailsModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.profileDetails,
    required super.educationalQualification,
    required super.sessionTaken,
  });

  factory TherapistDetailsModel.fromJson(Map<String, dynamic> json) {
    return TherapistDetailsModel(
      id: json['_id'] ??"",
      name: json['name'] ??"",
      email: json['email'] ??"",
      phoneNumber: json['phone_number'] ??"",
      profileDetails: TherapistProfileDetailsModel.fromJson(json['profile_details'] as Map<String, dynamic>),
      educationalQualification:
      json['educational_qualification'] ??"",
      sessionTaken: json['sessionTaken'] as int? ?? 0,
    );
  }

  factory TherapistDetailsModel.fromEntity(TherapistDetailsEntity entity) {
    return TherapistDetailsModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      profileDetails:
      TherapistProfileDetailsModel.fromEntity(entity.profileDetails),
      educationalQualification: entity.educationalQualification,
      sessionTaken: entity.sessionTaken,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'profile_details': (profileDetails is TherapistProfileDetailsModel)
          ? (profileDetails as TherapistProfileDetailsModel).toJson()
          : TherapistProfileDetailsModel.fromEntity(profileDetails).toJson(),
      'educational_qualification': educationalQualification,
      'sessionTaken': sessionTaken,
    };
  }
}
/// Model for therapist profile details.
class TherapistProfileDetailsModel extends TherapistProfileDetailsEntity {
  TherapistProfileDetailsModel({
    required super.designation,
    required super.experience,
    required super.address,
    required super.city,
    required super.state,
  });

  factory TherapistProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return TherapistProfileDetailsModel(
      designation: json['designation'] ??"",
      experience: json['experience'] != null ? DateTime.parse(json['experience']) : DateTime.now(),
      address: json['address'] ??"",
      city: json['city'] ??"",
      state: json['state'] ??"",
    );
  }

  factory TherapistProfileDetailsModel.fromEntity(
      TherapistProfileDetailsEntity entity) {
    return TherapistProfileDetailsModel(
      designation: entity.designation,
      experience: entity.experience,
      address: entity.address,
      city: entity.city,
      state: entity.state,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'designation': designation,
      'experience': experience,
      'address': address,
      'city': city,
      'state': state,
    };
  }
}




