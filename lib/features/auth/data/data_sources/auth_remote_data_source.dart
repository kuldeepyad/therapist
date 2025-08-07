import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:therapist/core/error/app_exceptions.dart';
import 'package:therapist/features/auth/data/models/therapist_model.dart';

import '../../../../core/constants/api_constants.dart';

abstract class AuthRemoteDataSource {
  Future<String> refreshToken(String refreshToken);

  Future<String> mobileSignIn(String mobile, String countryCode);

  Future<String> emailSignIn(String email);

  Future<void> sendMobileOTP(String mobile, String countryCode);

  Future<void> sendEmailOTP(String email);

  Future<TherapistModel> verifyMobileOTP(String mobile, String otp);

  Future<TherapistModel> verifyEmailOTP(String email, String otp);



}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<String> refreshToken(String refreshToken) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.refreshToken),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'refreshToken': refreshToken,
        }),
      );

      log('POST ${ApiConstants.refreshToken}');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $refreshToken',
      }}');
      log('Request Body: ${{
        'refreshToken': refreshToken,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('accessToken')) {
          return responseBody['accessToken'];
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Login failed',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Login failed',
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
  Future<String> mobileSignIn(String mobile, String countryCode) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.userAuthForMobile),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone_number': mobile,
          'countryCode': countryCode,
          'role': 'therapist',
        }),
      );

      log('POST ${ApiConstants.userAuthForMobile}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'phone_number': mobile,
        'countryCode': countryCode,
        'role': 'therapist',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('user')) {
          return responseBody['user']['_id'];
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Login failed',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Login failed',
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
  Future<String> emailSignIn(String email) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.userAuthForMobile),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'role': 'therapist',
        }),
      );

      log('POST ${ApiConstants.userAuthForMobile}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'email': email,
        'role': 'therapist',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('user')) {
          return responseBody['user']['_id'];
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Login failed',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Login failed',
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
  Future<void> sendMobileOTP(String mobile, String countryCode) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.sendOtpWithSms),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phoneNumber': mobile,
          'countryCode': countryCode,
          'role': 'therapist',
        }),
      );

      log('POST ${ApiConstants.sendOtpWithSms}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'phoneNumber': mobile,
        'countryCode': countryCode,
        'role': 'therapist',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
      } else {
        throw ServerException(
          message: 'Login failed',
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
  Future<void> sendEmailOTP(String email) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.sendOtpWithEmail),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'role': 'therapist',
        }),
      );

      log('POST ${ApiConstants.sendOtpWithEmail}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'email': email,
        'role': 'therapist',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
      } else {
        throw ServerException(
          message: 'Login failed',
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
  Future<TherapistModel> verifyMobileOTP(String mobile, String otp) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.validateOTP),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(
            {'phoneNumber': mobile, 'otp': otp, "role": "therapist"}),
      );

      log('POST ${ApiConstants.validateOTP}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'phoneNumber': mobile,
        'otp': otp,
        "role": "therapist"
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to verify OTP',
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
  Future<TherapistModel> verifyEmailOTP(String email, String otp) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.validateOTP),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(
            {'email': email, 'otp': int.parse(otp), "role": "therapist"}),
      );

      log('POST ${ApiConstants.validateOTP}');
      log('Request Headers: ${{'Content-Type': 'application/json'}}');
      log('Request Body: ${{
        'email': email,
        'otp': int.parse(otp),
        "role": "therapist"
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return TherapistModel.fromJson(responseBody['data']);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to verify OTP',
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
