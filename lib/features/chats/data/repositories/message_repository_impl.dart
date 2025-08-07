import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/app_failures.dart';
import '../../domain/entities/messages_entity.dart';
import '../../domain/repositories/message_repository.dart';
import '../data_sources/message_remote_data_source.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remoteDataSource;

  MessageRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> sendTextMessage(
      String chatId, String sentBy, String message) async {
    try {
      final response =
          await remoteDataSource.sendTextMessage(chatId, sentBy, message);

      return Right(response);
    } on FirebasePermissionDeniedException catch (e) {
      return Left(
          FirebasePermissionFailure(message: e.message, statusCode: 403));
    } on FirebaseDocumentNotFoundException catch (e) {
      return Left(
          FirebaseDocumentNotFoundFailure(message: e.message, statusCode: 404));
    } on FirebaseGeneralException catch (e) {
      return Left(FirebaseGeneralFailure(message: e.message, statusCode: 500));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> sendImageMessage(
      String chatId, String sentBy, File imageFile) async {
    try {
      final response =
          await remoteDataSource.sendImageMessage(chatId, sentBy, imageFile);

      return Right(response);
    } on FirebasePermissionDeniedException catch (e) {
      return Left(
          FirebasePermissionFailure(message: e.message, statusCode: 403));
    } on FirebaseDocumentNotFoundException catch (e) {
      return Left(
          FirebaseDocumentNotFoundFailure(message: e.message, statusCode: 404));
    } on FirebaseGeneralException catch (e) {
      return Left(FirebaseGeneralFailure(message: e.message, statusCode: 500));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> sendAudioMessage(
      String chatId, String sentBy, File audioFile) async {
    try {
      final response =
          await remoteDataSource.sendAudioMessage(chatId, sentBy, audioFile);

      return Right(response);
    } on FirebasePermissionDeniedException catch (e) {
      return Left(
          FirebasePermissionFailure(message: e.message, statusCode: 403));
    } on FirebaseDocumentNotFoundException catch (e) {
      return Left(
          FirebaseDocumentNotFoundFailure(message: e.message, statusCode: 404));
    } on FirebaseGeneralException catch (e) {
      return Left(FirebaseGeneralFailure(message: e.message, statusCode: 500));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Stream<Either<Failure, List<MessagesEntity>>> getChatMessages(
      String userId) async* {
    try {
      yield* remoteDataSource
          .getChatMessages(userId)
          .map((messages) => Right<Failure, List<MessagesEntity>>(messages));
    } catch (e) {
      yield const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> markMessagesAsRead(
      String chatDocumentId, String chatUserId) async {
    try {
      final existingChat =
      await remoteDataSource.markMessagesAsRead(chatDocumentId, chatUserId);

      return Right(existingChat);
    } on FirebasePermissionDeniedException catch (e) {
      return Left(
          FirebasePermissionFailure(message: e.message, statusCode: 403));
    } on FirebaseDocumentNotFoundException catch (e) {
      return Left(
          FirebaseDocumentNotFoundFailure(message: e.message, statusCode: 404));
    } on FirebaseGeneralException catch (e) {
      return Left(FirebaseGeneralFailure(message: e.message, statusCode: 500));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }
}
