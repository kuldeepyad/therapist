import 'dart:io';

import 'package:therapist/features/chats/data/models/messages_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

import '../../../../core/error/app_exceptions.dart';

abstract class MessageRemoteDataSource {
  Stream<List<MessagesModel>> getChatMessages(String docId);

  Future<void> sendTextMessage(String chatId, String sentBy, String message);

  Future<void> sendImageMessage(String chatId, String sentBy, File imageFile);

  Future<void> sendAudioMessage(String chatId, String sentBy, File audioFile);

  Future<void> markMessagesAsRead(String chatId, String sentBy);

}

class MessageRemoteDataSourceImpl implements MessageRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseStorage firebaseStorage;

  MessageRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseStorage,
  });

  @override
  Stream<List<MessagesModel>> getChatMessages(String docId) {
    return firestore
        .collection('LiveChats')
        .doc(docId)
        .collection('Messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return MessagesModel.fromFirestore(doc);
      }).toList();
    });
  }

  @override
  Future<void> sendTextMessage(
    String chatId,
    String sentBy,
    String message,
  ) async {
    try {
      final messageModel = MessagesModel(
        messageId: '',
        url: '',
        message: message,
        sentBy: sentBy,
        status: 'sent',
        messageType: 'text',
        timestamp: DateTime.now(),
      );

      // Start a Firestore batch operation to optimize multiple writes
      final batch = firestore.batch();

      // 1. Add the message to the Messages subCollection
      final messageRef = firestore
          .collection('LiveChats')
          .doc(chatId)
          .collection('Messages')
          .doc();
      batch.set(messageRef, messageModel.toJson());

      // 2. Update the last message fields in the main chat document
      final chatDocRef = firestore.collection('LiveChats').doc(chatId);
      batch.update(chatDocRef, {
        'lastMessage': message,
        'lastMessageType': 'text',
        'lastMessageTimestamp': DateTime.now(),
      });

      // Retrieve and update only the `unreadCount` for the target user
      final chatSnapshot = await chatDocRef.get();
      if (chatSnapshot.exists) {
        List<dynamic> participantsJson = chatSnapshot.get('participants');

        // Locate and update only the target participant
        for (var i = 0; i < participantsJson.length; i++) {
          if (participantsJson[i]['userId'] == sentBy) {
            participantsJson[i]['unreadCount'] =
                (participantsJson[i]['unreadCount'] ?? 0) + 1;
            break;
          }
        }

        // Batch update the modified participants array back to Firestore
        batch.update(chatDocRef, {'participants': participantsJson});
      }

      // Commit the batch operation for optimized performance
      await batch.commit();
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
  Future<void> sendImageMessage(
      String chatId, String sentBy, File imageFile) async {
    try {
      // Get original file extension
      final fileExtension = path.extension(imageFile.path);

      final storageRef = firebaseStorage.ref().child(
          'Chats/Images/${DateTime.now().millisecondsSinceEpoch}$fileExtension');

      // Upload the image
      await storageRef.putFile(imageFile);

      // Get the download URL
      final imageUrl = await storageRef.getDownloadURL();

      final messageModel = MessagesModel(
        messageId: '',
        url: imageUrl,
        message: '',
        sentBy: sentBy,
        status: 'sent',
        messageType: 'image',
        timestamp: DateTime.now(),
      );

      // Start a Firestore batch operation to optimize multiple writes
      final batch = firestore.batch();
      // 1. Add the message to the Messages subCollection
      final messageRef = firestore
          .collection('LiveChats')
          .doc(chatId)
          .collection('Messages')
          .doc();

      batch.set(messageRef, messageModel.toJson());

      // 2. Update the last message fields in the main chat document
      final chatDocRef = firestore.collection('LiveChats').doc(chatId);
      batch.update(chatDocRef, {
        'lastMessage': 'sent an image',
        'lastMessageType': 'image',
        'lastMessageTimestamp': DateTime.now(),
      });

      // Retrieve and update only the `unreadCount` for the target user
      final chatSnapshot = await chatDocRef.get();
      if (chatSnapshot.exists) {
        List<dynamic> participantsJson = chatSnapshot.get('participants');

        // Locate and update only the target participant
        for (var i = 0; i < participantsJson.length; i++) {
          if (participantsJson[i]['userId'] == sentBy) {
            participantsJson[i]['unreadCount'] =
                (participantsJson[i]['unreadCount'] ?? 0) + 1;
            break;
          }
        }

        // Batch update the modified participants array back to Firestore
        batch.update(chatDocRef, {'participants': participantsJson});
      }

      // Commit the batch operation for optimized performance
      await batch.commit();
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
  Future<void> sendAudioMessage(
      String chatId, String sentBy, File audioFile) async {
    try {
      // Get original file extension
      final fileExtension = path.extension(audioFile.path);

      final storageRef = firebaseStorage.ref().child(
          'Chats/Audios/${DateTime.now().millisecondsSinceEpoch}$fileExtension');

      // Upload the image
      await storageRef.putFile(audioFile);

      // Get the download URL
      final imageUrl = await storageRef.getDownloadURL();

      final messageModel = MessagesModel(
        messageId: '',
        url: imageUrl,
        message: '',
        sentBy: sentBy,
        status: 'sent',
        messageType: 'audio',
        timestamp: DateTime.now(),
      );

// Start a Firestore batch operation to optimize multiple writes
      final batch = firestore.batch();
      // 1. Add the message to the Messages subCollection
      final messageRef = firestore
          .collection('LiveChats')
          .doc(chatId)
          .collection('Messages')
          .doc();

      batch.set(messageRef, messageModel.toJson());

      // 2. Update the last message fields in the main chat document
      final chatDocRef = firestore.collection('LiveChats').doc(chatId);
      batch.update(chatDocRef, {
        'lastMessage': 'sent an audio',
        'lastMessageType': 'audio',
        'lastMessageTimestamp': DateTime.now(),
      });

      // Retrieve and update only the `unreadCount` for the target user
      final chatSnapshot = await chatDocRef.get();
      if (chatSnapshot.exists) {
        List<dynamic> participantsJson = chatSnapshot.get('participants');

        // Locate and update only the target participant
        for (var i = 0; i < participantsJson.length; i++) {
          if (participantsJson[i]['userId'] == sentBy) {
            participantsJson[i]['unreadCount'] =
                (participantsJson[i]['unreadCount'] ?? 0) + 1;
            break;
          }
        }

        // Batch update the modified participants array back to Firestore
        batch.update(chatDocRef, {'participants': participantsJson});
      }

      // Commit the batch operation for optimized performance
      await batch.commit();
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
  Future<void> markMessagesAsRead(String chatId, String sentBy) async {
    try {
      // Reference the chat document
      final chatDocRef = firestore.collection('LiveChats').doc(chatId);

      // Fetch the current chat document data
      final chatDoc = await chatDocRef.get();
      if (!chatDoc.exists) {
        throw FirebaseGeneralException(
            message: 'Chat document does not exist.');
      }

      // Parse the participants and update the unread count for the specific user
      List<dynamic> participants = chatDoc['participants'];

      // Map participants to JSON objects and update the unread count for the target user
      participants = participants.map((participant) {
        if (participant['userId'] == sentBy) {
          return {
            ...participant,
            'unreadCount': 0,
          };
        }
        return participant;
      }).toList();

      // Start a Firestore batch operation
      final batch = firestore.batch();

      // Update the participants array with unreadCount reset
      batch.update(chatDocRef, {'participants': participants});

      // Fetch all messages where status is not "read" and sentBy is not the same user
      final messagesQuery = await firestore
          .collection('LiveChats')
          .doc(chatId)
          .collection('Messages')
          .where('status', isNotEqualTo: 'read')
          .where('sentBy', isNotEqualTo: sentBy)
          .get();

      // Update each unread message to "read" status
      for (var message in messagesQuery.docs) {
        batch.update(message.reference, {'status': 'read'});
      }

      // Commit the batch update
      await batch.commit();

      // Update the chat document with the modified participants
      await chatDocRef.update({'participants': participants});
    } on FirebaseException catch (e) {
      throw FirebaseGeneralException(message: 'Firebase error: ${e.message}');
    } catch (e) {
      throw FirebaseGeneralException(message: 'Unexpected error: $e');
    }
  }
}
