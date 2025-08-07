import 'dart:io';

import 'package:therapist/features/chats/domain/entities/messages_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';

abstract class MessageRepository {
  Future<Either<Failure, void>> sendTextMessage(
      String chatId, String sentBy, String message);

  Future<Either<Failure, void>> sendImageMessage(
      String chatId, String sentBy, File imageFile);

  Future<Either<Failure, void>> sendAudioMessage(
      String chatId, String sentBy, File audioFile);

  Stream<Either<Failure, List<MessagesEntity>>> getChatMessages(String docId);

  Future<Either<Failure, void>> markMessagesAsRead(
      String chatDocumentId, String chatUserId);
}
