import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:therapist/features/auth/data/models/therapist_model.dart';
import 'package:therapist/features/my_account/data/models/all_slots_model.dart';
import 'package:therapist/features/my_account/domain/use_cases/update_therapist_usecase.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../domain/use_cases/create_slots_usecase.dart';
import '../../domain/use_cases/delete_slots_usecase.dart';
import '../../domain/use_cases/get_slots_usecase.dart';
import '../models/session_model.dart';

abstract class AccountRemoteDataSource {
  Future<TherapistModel> updateTherapistProfile(UpdateTherapistParams params);

  Future<TherapistModel> getTherapist(String token, String therapistId);

  Future<AllSlotsModel> getSlots(GetSlotsParams params);

  Future<void> deleteSlots(DeleteSlotsParams params);

  Future<void> createSlots(CreateSlotsParams params);

  Future<SessionPricingModel> getConsultationPricing(String token, String id);


}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final http.Client client;

  AccountRemoteDataSourceImpl({required this.client});

  @override
  Future<TherapistModel> updateTherapistProfile(
      UpdateTherapistParams params) async {
    try {
      final response = await client.post(
        Uri.parse("${ApiConstants.editTherapistProfile}/${params.therapistId}"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
        body: params.toEncodedJson(), // Use the URL-encoded body
      );

      log('POST ${ApiConstants.editTherapistProfile}/${params.therapistId}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Request Body: ${params.toEncodedJson()}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('therapist')) {
          return TherapistModel.fromJson(responseBody['therapist']);
        } else {
          throw ServerException(
            message:
                responseBody['message'] ?? 'Failed to update therapist data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to update therapist data',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } catch (e) {
      log(e.toString());
      throw ServerException(
        message: 'Unexpected error occurred',
        statusCode: 500,
      );
    }
  }

  @override
  Future<TherapistModel> getTherapist(String token, String therapistId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getTherapistDetail}/$therapistId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getTherapistDetail}/$therapistId');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('therapist')) {
          return TherapistModel.fromJson(responseBody['therapist']);
        } else {
          throw ServerException(
            message:
                responseBody['message'] ?? 'Failed to fetch therapist data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch therapist data',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } catch (e) {
      log(e.toString());
      throw ServerException(
        message: 'Unexpected error occurred',
        statusCode: 500,
      );
    }
  }

  @override
  Future<AllSlotsModel> getSlots(GetSlotsParams params) async {
    final uri =
        Uri.parse('${ApiConstants.getSlots}/${params.therapistId}')
            .replace(
      queryParameters: {
        'sessionType': params.sessionType,
        'appointmentType': params.appointmentType,
      },
    );

    // Log the final, complete URL that will be requested.
    log('GET ${uri.toString()}');
    log('Request Headers: ${json.encode({
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        })}');

    try {
      // 2. Make the GET request. Note that the 'body' parameter has been removed.
      final response = await client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
      );

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('slots') &&
            responseBody['slots'] is List) {
          final List<dynamic> slotsJson = responseBody['slots'];
          return AllSlotsModel.fromJson(slotsJson);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Invalid response format',
            statusCode: response.statusCode,
          );
        }
      } else {
        final errorMessage =
            json.decode(response.body)['message'] ?? 'Failed to fetch slots';
        throw ServerException(
          message: errorMessage,
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } on ServerException {
      rethrow; // Re-throw the specific exception without wrapping it.
    } catch (e) {
      log('Unexpected error in getSlots: ${e.toString()}');
      throw ServerException(
        message: 'An unexpected error occurred',
        statusCode: 500,
      );
    }
  }

  @override
  Future<void> deleteSlots(DeleteSlotsParams params) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.deleteSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
        body: jsonEncode({
          'therapistId': params.therapistId,
          'dayOfWeek': params.day,
          "startTime": params.startTime,
          "endTime": params.endTime,
          "sessionType": params.sessionType,
          "appointmentType": params.appointmentType
        }),
      );

      log('POST ${ApiConstants.deleteSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${params.token}',
      }}');
      log('Request Body: ${{
        'therapistId': params.therapistId,
        'dayOfWeek': params.day,
        "startTime": params.startTime,
        "endTime": params.endTime,
        "sessionType": params.sessionType,
        "appointmentType": params.appointmentType
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {

      } else {
        throw ServerException(
          message: 'Failed to Add Session Slots.',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } catch (e) {
      log(e.toString());
      throw ServerException(
        message: 'Unexpected error occurred',
        statusCode: 500,
      );
    }
  }

  @override
  Future<void> createSlots(CreateSlotsParams params) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.createSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
        body: jsonEncode({
          'therapistId': params.therapistId,
          'dayOfWeek': params.day,
          "startTime": params.startTime,
          "endTime": params.endTime,
          "sessionType": params.sessionType,
          "appointmentType": params.appointmentType
        }),
      );

      log('POST ${ApiConstants.createSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${params.token}',
      }}');
      log('Request Body: ${{
        'therapistId': params.therapistId,
        'dayOfWeek': params.day,
        "startTime": params.startTime,
        "endTime": params.endTime,
        "sessionType": params.sessionType,
        "appointmentType": params.appointmentType
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 201) {

      } else {
        throw ServerException(
          message: 'Failed to Add Session Slots.',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } catch (e) {
      log(e.toString());
      throw ServerException(
        message: 'Unexpected error occurred',
        statusCode: 500,
      );
    }
  }

  @override
  Future<SessionPricingModel> getConsultationPricing(
      String token, String id) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getSessionPricing),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'id': id,
        }),
      );

      log('POST ${ApiConstants.getSessionPricing}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'id': id,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return SessionPricingModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ??
                'Failed to Load Consultation Pricing',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to verify OTP',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } on ServerException catch (e) {
      throw ServerException(
        message: e.message,
        statusCode: e.statusCode,
      );
    } catch (e) {
      log('Unexpected error: $e');
      throw ServerException(
        message: 'Unexpected error occurred: ${e.toString()}',
        statusCode: 500,
      );
    }
  }

}
