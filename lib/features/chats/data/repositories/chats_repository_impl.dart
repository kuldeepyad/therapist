import 'package:dartz/dartz.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/app_failures.dart';
import '../../domain/entities/chats_entity.dart';
import '../../domain/repositories/chats_repository.dart';
import '../data_sources/chats_remote_data_source.dart';
import '../models/chats_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});


  @override
  Future<Either<Failure, bool>> toggleLiveStatus(String token, String therapistId, bool liveStatus) async {
    try {
      final user = await remoteDataSource.toggleLiveStatus(token,therapistId,liveStatus);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, String>> startChatSession(
      String token, String clientId, String therapistId) async {
    try {
      final therapist =
          await remoteDataSource.startChatSession(token, clientId, therapistId);
      return Right(therapist);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> endChatSession(
      String token,
      String liveChatId,
      int duration,
      int price,
      String endedBy,
      String reason,
      String reasonDesc) async {
    try {
      final therapist = await remoteDataSource.endChatSession(
          token, liveChatId, duration, price, endedBy, reason, reasonDesc);
      return Right(therapist);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, ChatsEntity>> checkOrCreateChat(
      ChatUserEntity user, ChatUserEntity targetUser, String sessionId) async {
    try {
      // Convert user and targetUser to ChatUserModels for lookup
      final userModel = ChatUserModel.fromEntity(user);
      final targetUserModel = ChatUserModel.fromEntity(targetUser);

      final existingChat = await remoteDataSource.checkOrCreateChat(
          userModel, targetUserModel, sessionId);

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

  @override
  Stream<Either<Failure, List<ChatsEntity>>> getChatsForUser(
      String userId) async* {
    try {
      yield* remoteDataSource
          .getChatsForUser(userId)
          .map((chats) => Right<Failure, List<ChatsEntity>>(chats));
    } catch (e) {
      yield const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> updateChatSession(
      String chatId, String sessionId, int duration) async {
    try {
      final existingChat =
          await remoteDataSource.updateChatSession(chatId, sessionId, duration);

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
