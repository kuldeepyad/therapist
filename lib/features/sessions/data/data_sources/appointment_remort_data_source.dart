import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:therapist/features/sessions/data/models/client_history_modle.dart';
import 'package:therapist/features/sessions/data/models/refer_model.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../models/appointment_detail_model.dart';
import '../models/appointment_model.dart';
import '../models/booking_history_model.dart';
import '../models/client_model.dart';
import '../models/session_notes_model.dart';
import '../models/user_model.dart';

abstract class AppointmentRemoteDataSource {
  Future<List<AppointmentModel>> getAllAppointments(
      String token, String userId, int status);

  Future<AppointmentDetailsModel> getAppointmentDetail(String token, String appointmentId);
  

  Future<List<ClientModel>> getClientList(String token);

  Future<List<ReferModel>> getReferList(String token);


  Future<List<BookingHistoryModel>> getBookingHistoryList(
      String token, String clientId);

  Future<List<SessionNotesModel>> getSessionNotes(
      String token, String clientId,String therapistId);

  Future<List<SessionNotesModel>> getSessionNotesByAppointment(
      String token, String appointmentId);


  Future<ClientHistoryModel> getClientHistory(String token, String clientId);

  Future<UserModel> getUser(String token,String userId);



}

class AppointmentRemoteDataSourceImpl implements AppointmentRemoteDataSource {
  final http.Client client;

  AppointmentRemoteDataSourceImpl({required this.client});

  @override
  Future<List<AppointmentModel>> getAllAppointments(String token, String therapistId, int status) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getTherapistAppointmentsByStatus),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistID': therapistId,
          'booking_status': status,
        }),
      );

      log('POST ${ApiConstants.getTherapistAppointmentsByStatus}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');

      log('Request Body: ${jsonEncode({
            'therapistID': therapistId,
            'booking_status': status,
          })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => AppointmentModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
                responseBody['message'] ?? 'Failed to fetch appointment list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
  Future<AppointmentDetailsModel> getAppointmentDetail(String token, String appointmentId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getAppointmentDetail),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'appointmentId': appointmentId,
        }),
      );

      log('GET ${ApiConstants.getAppointmentDetail}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return AppointmentDetailsModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to appointment details',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to appointment details',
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
  Future<List<ClientModel>> getClientList(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllUsersByTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getAllUsersByTherapist}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      })}');


      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => ClientModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch appointment list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
  Future<List<ReferModel>> getReferList(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getGivenSessionReferralList),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getGivenSessionReferralList}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      })}');


      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => ReferModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch appointment list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
  Future<List<BookingHistoryModel>> getBookingHistoryList(String token, String clientId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getClientBookingHistory}/$clientId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getClientBookingHistory}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => BookingHistoryModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch appointment list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
  Future<List<SessionNotesModel>> getSessionNotes(String token, String clientId, String therapistId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getAllSessionNotesByUserId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'userId': clientId,
          'therapistId': therapistId,
        }),
      );

      log('GET ${ApiConstants.getAllSessionNotesByUserId}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');

      log('Request Body: ${jsonEncode({
        'userId': clientId,
        'therapistId': therapistId,
      })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => SessionNotesModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch appointment list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
  Future<ClientHistoryModel> getClientHistory(String token, String clientId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getClientHistory}/$clientId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getClientHistory}/$clientId');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return ClientHistoryModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to appointment details',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to appointment details',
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
  Future<UserModel> getUser(String token,String userId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getUserDetails}/$userId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getUserDetails}/$userId');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return UserModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch user data',
            statusCode: response.statusCode,
          );
        }
      }  else {
        throw ServerException(
          message: 'Failed to fetch user data',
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
  Future<List<SessionNotesModel>> getSessionNotesByAppointment(String token, String appointmentId) async{
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getAllSessionNotesByAppointmentId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'appointmentId': appointmentId,
        }),
      );

      log('GET ${ApiConstants.getAllSessionNotesByAppointmentId}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');

      log('Request Body: ${jsonEncode({
        'appointmentId': appointmentId,
      })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => SessionNotesModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch session list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch appointment list',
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
