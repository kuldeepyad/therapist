import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../domain/entities/all_user_entity.dart';
import '../models/all_user_model.dart';
import '../models/earnig_model.dart';
import '../models/session_slot_model.dart';

abstract class TherapistRemoteDataSource {
  Future<SessionSlotModel> getSessionSlots(String token, String therapistId, String date);

  Future<SessionSlotModel> getPreconsultationSlots(String token, String date);

  Future<String> bookAppointment(
    String token,
    String userId,
    String bookingDate,
    int duration,
    List<Map<String, String>> bookingSlots,
    String bookingType,
    String therapistId,
  );

  Future<List<AllUserEntity>> getAllUsers(String token);

  Future<EarningModel> getEarningAndCounts(String token,String endDate,String startDate, String therapistId);

}

class TherapistRemoteDataSourceImpl implements TherapistRemoteDataSource {
  final http.Client client;

  TherapistRemoteDataSourceImpl({required this.client});

  @override
  Future<SessionSlotModel> getSessionSlots(
      String token, String therapistId, String date) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getTherapistSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistId': therapistId,
          'date': date,
        }),
      );

      log('GET ${ApiConstants.getTherapistSlots}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return SessionSlotModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch session list',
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
  Future<SessionSlotModel> getPreconsultationSlots(String token, String date) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getPreconsultationSlots),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'date': date,
        }),
      );

      log('GET ${ApiConstants.getPreconsultationSlots}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return SessionSlotModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch session list',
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
  Future<String> bookAppointment(String token, String userId, String bookingDate, int duration, List<Map<String, String>> bookingSlots, String bookingType, String therapistId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.bookAppointmentByTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "bookingDate": bookingDate,
          "bookingSlots": bookingSlots,
          "duration": duration,
          "userId": userId,
          "bookingType": bookingType,
          "type": "session",
          "therapistId": therapistId,

        }),
      );

      log('POST ${ApiConstants.bookAppointmentByTherapist}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Request Body: ${json.encode({
        "bookingDate": bookingDate,
        "bookingSlots": bookingSlots,
        "duration": duration,
        "userId": userId,
        "bookingType": bookingType,
        "type": "session",
        "therapistId": therapistId,

      })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
       return "success";
      } else {
        throw ServerException(
          message: 'Failed to book appointment',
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
  Future<List<AllUserEntity>> getAllUsers(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllUser),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getAllUser}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        // final Map<String, dynamic> responseBody = json.decode(response.body);
        final List<dynamic> jsonResponse = json.decode(response.body);

        return jsonResponse.map((json) => AllUserModel.fromJson(json)).toList();

        // return AllUserModel.fromJson(responseBody);
      } else {
        throw ServerException(
          message: 'Failed to fetch User list data',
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
  Future<EarningModel> getEarningAndCounts(String token, String endDate, String startDate, String therapistId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getEarningsAndCounts),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'endDate': endDate,
          'startDate': startDate,
          'therapistId': therapistId,
        }),
      );

      log('GET ${ApiConstants.getEarningsAndCounts}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      })}');
      log('Request Body: ${json.encode({
        'endDate': endDate,
        'startDate': startDate,
        'therapistId': therapistId,
      })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        // if (responseBody.containsKey('data')) {
          return EarningModel.fromJson(responseBody);
        // } else {
        //   throw ServerException(
        //     message: responseBody['message'] ?? 'Failed to fetch data',
        //     statusCode: response.statusCode,
        //   );
        // }
      } else {
        throw ServerException(
          message: 'Failed to fetch session list',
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
