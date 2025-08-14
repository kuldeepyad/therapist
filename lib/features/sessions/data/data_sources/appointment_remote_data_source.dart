import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:therapist/features/sessions/data/models/client_history_modle.dart';
import 'package:therapist/features/sessions/data/models/refer_model.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../models/appointment_model.dart';
import '../models/booking_history_model.dart';
import '../models/session_notes_model.dart';
import '../models/user_model.dart';

abstract class AppointmentRemoteDataSource {

  Future<List<AppointmentModel>> getUpcomingAppointments(
      String token, String therapistId);

  Future<List<AppointmentModel>> getCompletedAppointments(
      String token, String therapistId);

  Future<List<AppointmentModel>> getCancelledAppointments(
      String token, String therapistId);

  Future<AppointmentModel> getAppointmentDetail(String token, String appointmentId);
  

  Future<List<UserModel>> getClientList(String token,String therapistId);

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
  Future<List<AppointmentModel>> getUpcomingAppointments(String token, String therapistId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getupcomingappointmentsbytherapist}/$therapistId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },

      );

      log('GET ${ApiConstants.getupcomingappointmentsbytherapist}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('appointments')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['appointments'];
          return jsonResponse
              .map((json) => AppointmentModel.fromSummaryJson(json))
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
  Future<List<AppointmentModel>> getCompletedAppointments(String token, String therapistId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getcompletedappointmentsbytherapist}/$therapistId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },

      );

      log('GET ${ApiConstants.getcompletedappointmentsbytherapist}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('appointments')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['appointments'];
          return jsonResponse
              .map((json) => AppointmentModel.fromSummaryJson(json))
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
  Future<List<AppointmentModel>> getCancelledAppointments(String token, String therapistId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getcompletedappointmentsbytherapist}/$therapistId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },

      );

      log('GET ${ApiConstants.getcompletedappointmentsbytherapist}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
      })}');

      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('appointments')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['appointments'];
          return jsonResponse
              .map((json) => AppointmentModel.fromSummaryJson(json))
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
  Future<AppointmentModel> getAppointmentDetail(String token, String appointmentId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getappointmentdetails}/$appointmentId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },

      );

      log('GET ${ApiConstants.getappointmentdetails}/$appointmentId');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('appointment')) {
          return AppointmentModel.fromDetailJson(responseBody['appointment']);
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
  Future<List<UserModel>> getClientList(String token,String therapistId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getClientByTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'therapistId': therapistId,
          'type': "presentClient",
        }),
      );

      log('POST ${ApiConstants.getClientByTherapist}');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      })}');


      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('clients')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['clients'];
          return jsonResponse
              .map((json) => UserModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message:
            responseBody['message'] ?? 'Failed to fetch client list',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch client list',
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
