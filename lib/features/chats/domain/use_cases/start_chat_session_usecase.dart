import 'package:therapist/core/common/usecases/usecase.dart';
import 'package:therapist/core/error/app_failures.dart';
import 'package:therapist/features/chats/domain/repositories/chats_repository.dart';
import 'package:dartz/dartz.dart';

class StartChatSessionUsecase
    implements UseCase<String, StartChatSessionParams> {
  final ChatRepository repository;

  StartChatSessionUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(StartChatSessionParams params) async {
    return await repository.startChatSession(
        params.token, params.clientId, params.therapistId);
  }
}

class StartChatSessionParams {
  final String token;
  final String clientId;
  final String therapistId;

  StartChatSessionParams({
    required this.token,
    required this.clientId,
    required this.therapistId,
  });
}
