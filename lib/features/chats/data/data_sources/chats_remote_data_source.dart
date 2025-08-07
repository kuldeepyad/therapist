import 'dart:convert';
import 'dart:developer';

import 'package:therapist/core/constants/api_constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/app_exceptions.dart';
import '../models/chats_model.dart';

abstract class ChatRemoteDataSource {
  Future<String> startChatSession(
      String token, String clientId, String therapistId);

  Future<void> endChatSession(String token, String liveChatId, int duration,
      int price, String endedBy, String reason, String reasonDesc);

  Future<ChatsModel> checkOrCreateChat(
      ChatUserModel user, ChatUserModel targetUser, String sessionId);

  Stream<List<ChatsModel>> getChatsForUser(String userId);

  Future<void> updateChatSession(String chatId, String sessionId,int duration);

  // --- NEW METHOD SIGNATURE ADDED ---
  Future<bool> toggleLiveStatus(String token, String therapistId, bool liveStatus);

}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final FirebaseFirestore firestore;
  final http.Client client;

  ChatRemoteDataSourceImpl({
    required this.firestore,
    required this.client,
  });

  @override
  Future<String> startChatSession(
      String token, String clientId, String therapistId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.startChat),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'clientId': clientId,
          'therapistId': therapistId,
        }),
      );

      log('POST ${ApiConstants.startChat}');

      log('Request Body: ${{
        'clientId': clientId,
        'therapistId': therapistId,
      }}');

      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data')) {
          return responseBody['data']['liveChatId'];
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to start chat session',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to start chat session',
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
  Future<void> endChatSession(String token, String liveChatId, int duration,
      int price, String endedBy, String reason, String reasonDesc) async {

    try {
      final response = await client.post(
        Uri.parse(ApiConstants.endChat),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'liveChatId': liveChatId,
          'duration': duration,
          'price': price,
          'endedBy': endedBy,
          'reason': reason,
          'reasonDesc': reasonDesc,
        }),
      );

      log('POST ${ApiConstants.endChat}');

      log('Request Body: ${{
        'liveChatId': liveChatId,
        'duration': duration,
        'price': price,
        'endedBy': endedBy,
        'reason': reason,
        'reasonDesc': reasonDesc,
      }}');

      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {

      } else {
        throw ServerException(
          message: 'Failed to end chat session',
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
  Future<ChatsModel> checkOrCreateChat(
      ChatUserModel user, ChatUserModel targetUser, String sessionId) async {
    try {
      // Step 1: Query chats where either user is a participant
      final querySnapshot = await firestore.collection('LiveChats').get();

      // Step 2: Filter chats that have exactly both userId and targetUserId in participants
      for (var doc in querySnapshot.docs) {
        final participants = (doc['participants'] as List)
            .map((data) => ChatUserModel.fromJson(data))
            .toList();

        final hasUser = participants.any((p) => p.userId == user.userId);
        final hasTargetUser = participants.any((p) => p.userId == targetUser.userId);

        if (hasUser && hasTargetUser && participants.length == 2) {
          // Found a chat with exactly both users
          ChatsModel existingChat = ChatsModel.fromFirestore(doc);

          // Extract existing participants
          List<ChatUserModel> updatedParticipants = participants.map((p) {
            if (p.userId == user.userId) return user; // Update user details
            if (p.userId == targetUser.userId) {
              return targetUser; // Update target user details
            }
            return p;
          }).toList();

          // Convert existing sessions from Entity to Model if necessary
          final List<ChatSessionModel> existingSessions = existingChat.sessions
              .map((session) => ChatSessionModel.fromEntity(session))
              .toList();

          // Create a new session and add it to the existing list
          final newSession = ChatSessionModel(
            sessionId: sessionId,
            startDateTime: DateTime.now(),
            endDateTime: null, duration: null,
          );

          final updatedSessions = [...existingSessions, newSession];

          // Update Firestore with the new session list
          await firestore.collection('LiveChats').doc(existingChat.chatId).update({
            'sessions':
                updatedSessions.map((session) => session.toJson()).toList(),
          });

          // Return updated chat model
          return existingChat.copyWith(
              sessions: updatedSessions, participants: updatedParticipants);
        }
      }

      final newSession = [
        ChatSessionModel(
            sessionId: sessionId,
            startDateTime: DateTime.now(),
            endDateTime: null,
            duration: null)
      ];

      // Step 3: If no existing chat found, create a new one
      final newChat = ChatsModel(
          chatId: '',
          // Firestore will assign an ID upon creation
          lastMessage: 'Tap to start a conversation',
          lastMessageType: 'text',
          chatStatus: 'Active',
          lastMessageTimestamp: DateTime.now(),
          participants: [user, targetUser],
          sessions: newSession);

      final docRef = await firestore.collection('LiveChats').add(newChat.toJson());
      return newChat.copyWith(chatId: docRef.id);
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw FirebasePermissionDeniedException(message: 'Permission denied.');
      } else {
        throw FirebaseGeneralException(message: 'Firebase error: ${e.message}');
      }
    } catch (e) {
      throw FirebaseGeneralException(message: 'Unexpected error: $e');
    }
  }

  @override
  Stream<List<ChatsModel>> getChatsForUser(String userId) {
    return firestore.collection('LiveChats').snapshots().map((snapshot) {
      List<ChatsModel> chats = [];
      for (var doc in snapshot.docs) {
        // Parse the document data
        ChatsModel chat = ChatsModel.fromFirestore(doc);

        // Check if the userId is present in the participants array
        bool userInChat = chat.participants
            .any((participant) => participant.userId == userId);

        if (userInChat) {
          chats.add(chat);
        }
      }

      if (chats.isNotEmpty) {
        chats.sort(
            (a, b) => b.lastMessageTimestamp.compareTo(a.lastMessageTimestamp));
      }

      return chats;
    });
  }

  @override
  Future<void> updateChatSession(String chatId, String sessionId,int duration) async{
    try {
      // Reference the chat document
      final chatDocRef = firestore.collection('LiveChats').doc(chatId);

      // Fetch the current chat document data
      final chatDoc = await chatDocRef.get();
      if (!chatDoc.exists) {
        throw FirebaseGeneralException(
            message: 'Chat document does not exist.');
      }

      // Parse the sessions and update the unread count for the specific user
      List<dynamic> sessions = chatDoc['sessions'];

      // Map sessions to JSON objects and update the unread count for the target user
      sessions = sessions.map((session) {
        if (session['sessionId'] == sessionId) {
          return {
            ...session,
            'endDateTime': DateTime.now(),
            'duration': duration,
          };
        }
        return session;
      }).toList();

      // Update the chat document with the modified sessions
      await chatDocRef.update({'sessions': sessions});
    } on FirebaseException catch (e) {
      throw FirebaseGeneralException(message: 'Firebase error: ${e.message}');
    } catch (e) {
      throw FirebaseGeneralException(message: 'Unexpected error: $e');
    }
  }


  // --- NEW METHOD IMPLEMENTATION ---
  @override
  Future<bool> toggleLiveStatus(String token, String therapistId, bool liveStatus) async {
    final uri = Uri.parse('${ApiConstants.toggleLiveStatus}/$therapistId');
    try {
      final response = await client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'live_status': liveStatus,
        }),
      );

      log('POST $uri');
      log('Request Headers: ${{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      }}');
      log('Request Body: ${{
        'live_status': liveStatus,
      }}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('data') && responseBody['data'] is Map) {
          final data = responseBody['data'] as Map<String, dynamic>;
          if (data.containsKey('live_status') && data['live_status'] is bool) {
            return data['live_status'];
          }
        }
        // If the expected data is not found, throw an exception
        throw ServerException(
          message: responseBody['message'] ?? 'Failed to update live status: Invalid response format',
          statusCode: response.statusCode,
        );
      } else {
        // Try to parse the error message from the response body
        final Map<String, dynamic> errorBody = json.decode(response.body);
        throw ServerException(
          message: errorBody['message'] ?? 'Failed to update live status',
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
