import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel(
      {required super.id,
      required super.name,
      required super.email,
      required super.phone,
      required super.role,
      super.userType,
      super.concerns,
      super.subConcerns,
      required super.refreshToken,
      required super.accessToken,
      required super.walletAmount,
      required super.createdAt,
      super.profileDetails});

  // factory UserModel.fromJson(Map<String, dynamic> json) {
  //   return UserModel(
  //     id: json['user']['_id'] ?? "",
  //     name: json['user']['name'] ?? "",
  //     email: json['user']['email'] ?? "",
  //     phone: json['user']['phone_number'] ?? "",
  //     role: json['user']['role'] ?? "",
  //     userType: json['user']['userType'] != null && json['user']['userType']!="" ? UserTypeModel.fromJson(json['user']['userType']) : null,
  //     concerns: json['user']['concerns'] != null  && (json['user']['concerns'] as List).isNotEmpty
  //         ? (json['user']['concerns'] as List)
  //             .map((e) => ConcernModel.fromJson(e as Map<String, dynamic>))
  //             .toList()
  //         : null,
  //     subConcerns: json['user']['subConcerns'] != null && (json['user']['concerns'] as List).isNotEmpty
  //         ? (json['user']['subConcerns'] as List)
  //             .map((e) => SubConcernModel.fromJson(e as Map<String, dynamic>))
  //             .toList()
  //         : null,
  //     refreshToken: json['refreshToken'] ?? "",
  //     accessToken: json['token'] ?? "",
  //   );
  // }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      phone: json['phone_number'] ?? "",
      role: json['role'] ?? "",
      // walletAmount: json['wallet_amount'] ?? 0,
      walletAmount: (json['wallet_amount'] as num?)?.toDouble() ?? 0.0,

      // userType: json['userType'] != null && json['userType'] != ""
      //     ? UserTypeModel.fromJson(json['userType'])
      //     : null,
      // concerns:
      //     json['concerns'] != null && (json['concerns'] as List).isNotEmpty
      //         ? (json['concerns'] as List)
      //             .map((e) => ConcernModel.fromJson(e as Map<String, dynamic>))
      //             .toList()
      //         : null,
      // subConcerns: json['subConcerns'] != null &&
      //         (json['subConcerns'] as List).isNotEmpty
      //     ? (json['subConcerns'] as List)
      //         .map((e) => SubConcernModel.fromJson(e as Map<String, dynamic>))
      //         .toList()
      //     : null,
      refreshToken: json['refreshToken'] ?? "",
      accessToken: json['token'] ?? "",
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),

      profileDetails:
          json['profile_details'] != null && json['profile_details'] != ""
              ? ClientProfileDetailsModel.fromJson(json['profile_details'])
              : null,
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      role: entity.role,
      userType: entity.userType,
      concerns: entity.concerns,
      subConcerns: entity.subConcerns,
      refreshToken: entity.refreshToken,
      accessToken: entity.accessToken,
      walletAmount: entity.walletAmount,
      createdAt: entity.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone_number': phone,
      'role': role,
      'userType': userType,
      'wallet_amount': walletAmount,
      // 'concerns': concerns?.map((c) {
      //   if (c is ConcernModel) {
      //     return c.toJson();
      //   } else {
      //     return ConcernModel.fromEntity(c).toJson();
      //   }
      // }).toList(),
      // 'subConcerns': subConcerns?.map((sc) {
      //   if (sc is SubConcernModel) {
      //     return sc.toJson();
      //   } else {
      //     return SubConcernModel.fromEntity(sc).toJson();
      //   }
      // }).toList(),
      'refreshToken': refreshToken,
      'token': accessToken,
    };
  }
}

class ClientProfileDetailsModel extends ProfileDetailsEntity {
  ClientProfileDetailsModel(
      {required super.gender,
      required super.age,
      required super.address,
      required super.city,
      required super.state,
      required super.dob});

  factory ClientProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return ClientProfileDetailsModel(
      gender: json['gender'] ?? "",
      age: json['age'] ?? "0",
      address: json['address'] ?? "",
      city: json['city'] ?? "",
      state: json['state'] ?? "",
      dob: json['dob'] != null
          ? DateTime.parse(json['dob'])
          : DateTime.now(),

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'age': age,
      'address': address,
      'city': city,
      'state': state,
      'dob': dob,
    };
  }
}
