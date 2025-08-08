import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:therapist/features/insights/data/models/transaction_model.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../models/appointment_graph_model.dart';
import '../models/live_chat_graph_model.dart';

abstract class InsightsRemoteDataSource {
  Future<AppointmentGraphModel> getAppointmentGraph(String token);

  Future<LiveChatGraphModel> getLiveChatGraph(String token);

  Future<List<TransactionModel>> getTransactionHistoryForTherapist(
      String token, String startDate, String endDate);
}

class InsightsRemoteDataSourceImpl implements InsightsRemoteDataSource {
  final http.Client client;

  InsightsRemoteDataSourceImpl({required this.client});

  @override
  Future<AppointmentGraphModel> getAppointmentGraph(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllAppointmentDataPerMonth),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getAllAppointmentDataPerMonth}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        // if (responseBody.containsKey('data')) {
        return AppointmentGraphModel.fromJson(responseBody);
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

  @override
  Future<LiveChatGraphModel> getLiveChatGraph(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllLiveChatDataPerMonth),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('GET ${ApiConstants.getAllLiveChatDataPerMonth}');
      log('Request Headers: ${json.encode({
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          })}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        // if (responseBody.containsKey('data')) {
        return LiveChatGraphModel.fromJson(responseBody);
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

  @override
  Future<List<TransactionModel>> getTransactionHistoryForTherapist(String token, String startDate, String endDate) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getTransactionHistoryForTherapist),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'startDate': startDate,
          'endDate': endDate,
        }),
      );

      log('POST ${ApiConstants.getTransactionHistoryForTherapist}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      }}');
      log('Request Body: ${{
        'startDate': startDate,
        'endDate': endDate,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        // --- Optimization: Decode the JSON only once ---
        final Map<String, dynamic> responseBody = json.decode(response.body);

        if (responseBody.containsKey('transactions') && responseBody['transactions'] is List) {
          // Now, directly use the list from the decoded body
          final List<dynamic> transactionsJson = responseBody['transactions'];

          // This line now correctly returns a List<TransactionModel>
          return transactionsJson
              .map((json) => TransactionModel.fromJson(json))
              .toList();
        } else {
          // Handle cases where 'transactions' key is missing or not a list
          throw ServerException(
            message: responseBody['message'] ?? 'Invalid response format',
            statusCode: response.statusCode,
          );
        }
      } else {
        // Decode the error message if available
        final errorMessage = json.decode(response.body)['message'] ?? 'Failed to fetch data';
        throw ServerException(
          message: errorMessage,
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
