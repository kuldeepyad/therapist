import '../../domain/entities/appointment_entity.dart';

/// The BookingModel extends the BookingEntity and adds JSON (de)serialization.
class AppointmentModel extends AppointmentEntity {
  AppointmentModel({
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
    required super.userDetails,
    required super.appointmentNo,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['_id'],
      therapistId: json['therapist_id'],
      bookingDate: DateTime.parse(json['booking_date']),
      bookingDuration: json['booking_duration'],
      bookingSlots: (json['booking_slots'] as List)
          .map((slot) => BookingSlotModel.fromJson(slot)).toList(),
      bookingType: json['booking_type'],
      userId: json['user_id'],
      bookingStatus: json['booking_status'],
      createdAt: DateTime.parse(json['created_at']),
      paymentMode: json['payment_mode'] ?? "",
      paymentStatus: json['payment_status'] ?? "",
      amount: json['amount'] ?? "",
      paymentId: json['payment_id'] ?? "",
      orderId: json['order_id'] ?? "",
      meetLink: json['meet_link'] ?? "",
      isAffordable: json['price_type'] ?? false,
      type: json['type'],
      appointmentNo: json['appointment_no'],
      userDetails: json['userDetails'] != null
          ? UserDetailsModel.fromJson(json['userDetails'] as Map<String, dynamic>)
          : UserDetailsModel( //Provide a default value.
        id: "", // Provide suitable defaults
        name: "",
        phoneNumber: "",
        email: "",
        userProfileDetails: UserProfileDetailsModel(address: ""),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'therapist_id': therapistId,
      'booking_date': bookingDate.toIso8601String(),
      'booking_duration': bookingDuration,
      'booking_slots': bookingSlots,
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
      'therapistDetails': userDetails,
    };
  }
}

/// The BookingSlotModel extends BookingSlotEntity and adds JSON (de)serialization.
class BookingSlotModel extends BookingSlotEntity {
  BookingSlotModel({
    required super.mSchdFrom,
    required super.mSchdTo});

  factory BookingSlotModel.fromJson(Map<String, dynamic> json) {
    return BookingSlotModel(
      mSchdFrom: json['m_schd_from'],
      mSchdTo: json['m_schd_to'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'm_schd_from': mSchdFrom,
      'm_schd_to': mSchdTo,
    };
  }
}

/// The TherapistModel extends TherapistEntity and adds JSON (de)serialization.
class BookingTherapistModel extends BookingTherapistEntity {
  BookingTherapistModel({
    required super.id,
    required super.name,
    required super.profileDetails,
    required super.educationalQualification,
    required super.sessionTaken,
  });

  factory BookingTherapistModel.fromJson(Map<String, dynamic> json) {
    return BookingTherapistModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      profileDetails: UserDetailsModel.fromJson(json['userDetails']),
      educationalQualification: json['educational_qualification'],
      sessionTaken: json['sessionTaken'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'profile_details': profileDetails,
      'educational_qualification': educationalQualification,
      'sessionTaken': sessionTaken,
    };
  }
}

/// The ProfileDetailsModel extends ProfileDetailsEntity and adds JSON (de)serialization.
class UserDetailsModel extends UserDetailsEntity {
  UserDetailsModel({
    required super.id,
    required super.name,
    required super.phoneNumber,
    required super.email,
    required super.userProfileDetails,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      phoneNumber: json['phone_number'] ?? "",
      email: json['email'] ?? "",
      userProfileDetails: json['profile_details'] != null
          ? UserProfileDetailsModel.fromJson(
          json['profile_details'] as Map<String, dynamic>)
          : UserProfileDetailsModel(address: ""),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'phone_number': phoneNumber,
      'email': email,
      'profile_details': userProfileDetails,
    };
  }
}

class UserProfileDetailsModel extends UserProfileDetailsEntity {
  UserProfileDetailsModel({
    required super.address,
  });

  factory UserProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserProfileDetailsModel(
      address: json['address'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
    };
  }
}