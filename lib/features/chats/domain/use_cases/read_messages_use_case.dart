import 'package:therapist/features/chats/domain/repositories/message_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class ReadMessagesUsecase implements UseCase<void, ReadMessageParams> {
  final MessageRepository repository;

  ReadMessagesUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(ReadMessageParams params) {
    return repository.markMessagesAsRead(params.chatId, params.userId);
  }
}

class ReadMessageParams {
  final String chatId;
  final String userId;

  ReadMessageParams({
    required this.chatId,
    required this.userId,
  });
}
