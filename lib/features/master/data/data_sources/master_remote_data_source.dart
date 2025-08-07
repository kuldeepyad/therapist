import 'dart:convert';
import 'dart:developer';

import 'package:therapist/features/master/data/models/concern_model.dart';
import 'package:therapist/features/master/data/models/expertise_model.dart';
import 'package:therapist/features/master/data/models/speciality_model.dart';
import 'package:therapist/features/master/data/models/state_model.dart';
import 'package:therapist/features/master/data/models/user_type_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';

abstract class MasterRemoteDataSource {
  Future<List<UserTypeModel>> getUserTypes(String token);

  Future<List<ExpertiseModel>> getExpertise(String token);

  Future<List<StateModel>> getStates(String token);

  Future<List<SpecialityModel>> getSpeciality(String token);

  Future<List<ConcernModel>> getConcerns(String token, String userType);
}

class MasterRemoteDataSourceImpl implements MasterRemoteDataSource {
  final http.Client client;

  MasterRemoteDataSourceImpl({required this.client});

  @override
  Future<List<UserTypeModel>> getUserTypes(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllUserTypes),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getAllUserTypes}');
      log('Request Headers: ${{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('userType')) {
          final List<dynamic> jsonResponse =
              json.decode(response.body)['userType'];
          return jsonResponse
              .map((json) => UserTypeModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch data',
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
  Future<List<ConcernModel>> getConcerns(String userType, String token) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.getConcernByRole),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'userType': userType,
        }),
      );

      log('POST ${ApiConstants.getConcernByRole}');
      log('Request Headers: ${{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }}');
      log('Request Body: ${{'userType': userType}}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse =
              json.decode(response.body)['data']['concerns'];
          return jsonResponse
              .map((json) => ConcernModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch data',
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
  Future<List<ExpertiseModel>> getExpertise(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllExpertise),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getAllExpertise}');
      log('Request Headers: ${{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => ExpertiseModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch data',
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
  Future<List<SpecialityModel>> getSpeciality(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getAllSpecialization),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getAllSpecialization}');
      log('Request Headers: ${{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse
              .map((json) => SpecialityModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch data',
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
  Future<List<StateModel>> getStates(String token) async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.getStateList),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log('POST ${ApiConstants.getStateList}');
      log('Request Headers: ${{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          final List<dynamic> jsonResponse = json.decode(response.body)['data'];
          return jsonResponse.map((json) => StateModel.fromJson(json)).toList();
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch data',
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
