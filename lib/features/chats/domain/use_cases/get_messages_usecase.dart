import 'package:therapist/core/common/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/messages_entity.dart';
import '../repositories/message_repository.dart';

class GetMessagesUsecase implements StreamUseCase<List<MessagesEntity>, String>{
  final MessageRepository repository;

  GetMessagesUsecase({required this.repository});

  @override
  Stream<Either<Failure, List<MessagesEntity>>> call(String docId) {
    return repository.getChatMessages(docId);
  }
}
