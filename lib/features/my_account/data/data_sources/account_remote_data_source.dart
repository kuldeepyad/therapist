import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:therapist/features/auth/data/models/therapist_model.dart';
import 'package:therapist/features/my_account/domain/use_cases/update_therapist_usecase.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../models/session_model.dart';

abstract class AccountRemoteDataSource {
  Future<TherapistModel> updateTherapistProfile(UpdateTherapistParams params);

  Future<PricingModel> getConsultationPricing(String token, String id);

  Future<TherapistModel> getTherapist(String token, String therapistId);

  Future<List<SessionSlotModel>> getSessionSlots(String token, String therapistId,bool priceType);

  Future<void> generateSessionSlots(String token, String therapistId, int day,
      String startTime, String endTime, bool affordable);

  Future<void> deleteSessionSlots(String token, String therapistId, int day, String startTime, String endTime);

  Future<void> deleteInPersonSessionSlots(String token, String therapistId, int day, String startTime, String endTime);

  Future<void> deletePreConsultationSessionSlots(String token, String therapistId, int day, String startTime, String endTime);


  Future<void> generateTherapistInPersonSlots(String token, String therapistId,
      int day, String startTime, String endTime, bool affordable);

  Future<void> generateTherapistPreconsultationSlots(
      String token,
      String therapistId,
      int day,
      String startTime,
      String endTime,
      bool affordable);


  Future<List<SessionSlotModel>> getSessionSlotsInPerson(String token, String therapistId,bool priceType);

  Future<List<SessionSlotModel>> getSessionSlotsPreConsultation(String token, String therapistId,bool priceType);



}





class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final http.Client client;

  AccountRemoteDataSourceImpl({required this.client});

  @override
  Future<TherapistModel> updateTherapistProfile(
      UpdateTherapistParams params) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.updateTherapistDetail),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${params.token}',
        },
        body: params.toEncodedJson(), // Use the URL-encoded body
      );

      log('POST ${ApiConstants.updateTherapistDetail}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Request Body: ${params.toEncodedJson()}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return TherapistModel.fromJson(responseBody['data']);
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
        if (responseBody.containsKey('data')) {
          return TherapistModel.fromJson(responseBody['data']);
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
  Future<PricingModel> getConsultationPricing(String token, String id) async {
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
          return PricingModel.fromJson(responseBody['data']);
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

  @override
  Future<List<SessionSlotModel>> getSessionSlots(String token, String therapistId,bool priceType) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getSessionSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistId': therapistId,
          'price_type': priceType,
        }),
      );

      log('GET ${ApiConstants.getSessionSlots}/$therapistId');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse =
              json.decode(response.body)['data']['slots'];
          return jsonResponse
              .map((json) => SessionSlotModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch therapist list',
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
  Future<void> generateSessionSlots(String token, String therapistId, int day,
      String startTime, String endTime, bool affordable) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.generateSessionSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
          "affordable": affordable
        }),
      );

      log('POST ${ApiConstants.generateSessionSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
  Future<void> deleteSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.deleteSessionSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
        }),
      );

      log('POST ${ApiConstants.deleteSessionSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
  Future<void> generateTherapistInPersonSlots(String token, String therapistId,
      int day, String startTime, String endTime, bool affordable) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.generateTherapistInPersonSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
          "affordable": affordable
        }),
      );

      log('POST ${ApiConstants.generateTherapistInPersonSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
  Future<void> generateTherapistPreconsultationSlots(String token, String therapistId, int day, String startTime, String endTime, bool affordable) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.generateTherapistPreConsultationSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
          "affordable": affordable
        }),
      );

      log('POST ${ApiConstants.generateTherapistPreConsultationSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
  Future<List<SessionSlotModel>> getSessionSlotsInPerson(String token, String therapistId, bool priceType) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getInPersonSlotsByTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistId': therapistId,
          'price_type': priceType,
        }),
      );

      log('GET ${ApiConstants.getInPersonSlotsByTherapist}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      })}');
      log('Request Body: ${{
        'therapistId': therapistId,
        'price_type': priceType,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse =
          json.decode(response.body)['data']['inPerson_slots'];
          return jsonResponse
              .map((json) => SessionSlotModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch therapist list',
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
  Future<List<SessionSlotModel>> getSessionSlotsPreConsultation(String token, String therapistId, bool priceType) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getPreConsultationSlotsByTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistId': therapistId,
          'price_type': priceType,
        }),
      );

      log('GET ${ApiConstants.getPreConsultationSlotsByTherapist}/$therapistId');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      })}');
      log('Request Body: ${{
        'therapistId': therapistId,
        'price_type': priceType,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse =
          json.decode(response.body)['data']['preconsultation_slots'];
          return jsonResponse
              .map((json) => SessionSlotModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch therapist list',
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
  Future<void> deleteInPersonSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.deleteInPersonSessionSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
        }),
      );

      log('POST ${ApiConstants.deleteInPersonSessionSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('message')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
  Future<void> deletePreConsultationSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.deletePreConsultationSessionSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'day': day,
          'start_time': startTime,
          "end_time": endTime,
          "therapistId": therapistId,
        }),
      );

      log('POST ${ApiConstants.deletePreConsultationSessionSlots}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }}');
      log('Request Body: ${{
        'day': day,
        'start_time': startTime,
        "end_time": endTime,
        "therapistId": therapistId,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('message')) {
          // return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to Add Session Slots.',
            statusCode: response.statusCode,
          );
        }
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
}
