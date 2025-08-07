import 'package:therapist/features/sessions/domain/entities/client_entity.dart';

class ClientModel extends ClientEntity {
  ClientModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.role,
    required super.isActive,
    // required super.walletAmount,
    required super.clientDetails,
    required super.clientNo});


  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      phone: json['phone_number'] ?? "",
      // walletAmount:json['wallet_amount'] ?? 0,
      role: json['role'] ?? "",
      clientNo: json['client_no'] ?? "",
      isActive: json['isActive'] ?? false,
      clientDetails: json['profile_details'] != null ? ClientDetailsModel.fromJson(json['profile_details']) : null,
    );
  }

  factory ClientModel.fromEntity(ClientEntity entity) {
    return ClientModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      role: entity.role,
      isActive: entity.isActive,
      // walletAmount: entity.walletAmount,
      clientDetails: entity.clientDetails,
      clientNo: entity.clientNo,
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
      'profile_details': clientDetails,
      // 'wallet_amount': walletAmount,
    };
  }
}

class ClientDetailsModel extends ClientDetailsEntity {
  ClientDetailsModel({
    required super.gender,
    required super.age,
    required super.address,
    required super.city,
    required super.state,
    required super.bloodGroup,
    required super.pinCode,
  });

  factory ClientDetailsModel.fromJson(Map<String, dynamic> json) {
    return ClientDetailsModel(
      gender: json['gender'] ?? "",
      // age: json['age'] ?? 0,
      age: json['age'] ?? "0",
      address: json['address'] ?? " ",
      city: json['city'] ?? "",
      state: json['state'] ?? " ",
      bloodGroup: json['blood_group'] ?? " ",
      pinCode: json['pinCode'] ?? " ",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'dob': age,
      'designation': address,
      'experience': city,
      'languages': state,
      'address': bloodGroup,
      'city': pinCode,
      'state': state,
    };
  }
}




