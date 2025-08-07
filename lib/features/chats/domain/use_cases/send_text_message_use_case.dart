import 'package:dartz/dartz.dart';
import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/message_repository.dart';

class SendTextMessageUsecase implements UseCase<void, SendTextParams>{
  final MessageRepository repository;

  SendTextMessageUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(SendTextParams params) {
    return repository.sendTextMessage(params.chatId,params.sentBy,params.message);
  }
}

class SendTextParams {
  final String chatId; final String sentBy; final String message;

  SendTextParams({
    required this.chatId,
    required this.sentBy,
    required this.message,
  });
}
