import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class UpdateTherapistUsecase
    implements UseCase<TherapistEntity, UpdateTherapistParams> {
  final AccountRepository repository;

  UpdateTherapistUsecase({required this.repository});

  @override
  Future<Either<Failure, TherapistEntity>> call(UpdateTherapistParams params) async {
    return await repository.updateTherapistProfile(params);
  }
}

class UpdateTherapistParams {
  final String token;
  final String therapistId;
  final String? name;
  final String? phoneNumber;
  final String? email;
  final String? dob;
  final String? gender;
  final String? educationQualification;
  final String? designation;
  final int? experience;
  final List<String>? specialization;
  final List<String>? concerns;
  final String? biography;
  final String? organization;
  final List<String>? languages;
  final String? address;
  final String? city;
  final String? state;
  final List<String>? expertise;
  final String? googleMeetLink;
  final String? accountHolderName;
  final String? accountNumber;
  final String? bankName;
  final String? branchAddress;
  final String? ifscCode;

  UpdateTherapistParams({
    required this.token,
    required this.therapistId,
    this.name,
    this.phoneNumber,
    this.email,
    this.dob,
    this.gender,
    this.educationQualification,
    this.designation,
    this.experience,
    this.specialization,
    this.concerns,
    this.biography,
    this.organization,
    this.languages,
    this.address,
    this.city,
    this.state,
    this.expertise,
    this.googleMeetLink,
    this.accountHolderName,
    this.accountNumber,
    this.bankName,
    this.branchAddress,
    this.ifscCode,
  });

  /// Converts only non-null fields to a JSON map.
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['therapistId'] = therapistId;
    data['token'] = token;
    if (name != null) data['name'] = name;
    if (phoneNumber != null) data['phoneNumber'] = phoneNumber;
    if (email != null) data['email'] = email;
    if (dob != null) data['dob'] = dob;
    if (gender != null) data['gender'] = gender;
    if (educationQualification != null) {
      data['educationQualification'] = educationQualification;
    }
    if (designation != null) data['designation'] = designation;
    if (experience != null) data['experience'] = experience;
    if (specialization != null) data['specialization'] = specialization;
    if (concerns != null) data['concerns'] = concerns;
    if (biography != null) data['biography'] = biography;
    if (organization != null) data['organization'] = organization;
    if (languages != null) data['languages'] = languages;
    if (address != null) data['address'] = address;
    if (city != null) data['city'] = city;
    if (state != null) data['state'] = state;
    if (expertise != null) data['expertise'] = expertise;
    if (googleMeetLink != null) data['googleMeetLink'] = googleMeetLink;
    if (accountHolderName != null) {
      data['accountHolderName'] = accountHolderName;
    }
    if (accountNumber != null) data['accountNumber'] = accountNumber;
    if (bankName != null) data['bankName'] = bankName;
    if (branchAddress != null) data['branchAddress'] = branchAddress;
    if (ifscCode != null) data['ifscCode'] = ifscCode;

    return data;
  }

  /// Encodes the JSON map to a JSON string.
  String toEncodedJson() {
    return jsonEncode(toJson());
  }
}
