import 'package:therapist/core/common/usecases/usecase.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/chats_entity.dart';
import '../repositories/chats_repository.dart';

class GetChatsForUserUsecase
    implements StreamUseCase<List<ChatsEntity>, String> {
  final ChatRepository repository;

  GetChatsForUserUsecase({required this.repository});

  @override
  Stream<Either<Failure, List<ChatsEntity>>> call(String userId) {
    return repository.getChatsForUser(userId);
  }
}
