import 'package:therapist/core/common/usecases/usecase.dart';
import 'package:therapist/core/error/app_failures.dart';
import 'package:therapist/features/chats/domain/repositories/chats_repository.dart';
import 'package:dartz/dartz.dart';

class EndChatSessionUsecase implements UseCase<void, EndChatSessionParams> {
  final ChatRepository repository;

  EndChatSessionUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(EndChatSessionParams params) async {
    return await repository.endChatSession(
      params.token,
      params.liveChatId,
      params.duration,
      params.price,
      params.endedBy,
      params.reason,
      params.reasonDesc,
    );
  }
}

class EndChatSessionParams {
  final String token;
  final String liveChatId;
  final int duration;
  final int price;
  final String endedBy;
  final String reason;
  final String reasonDesc;

  EndChatSessionParams({
    required this.token,
    required this.liveChatId,
    required this.duration,
    required this.price,
    required this.endedBy,
    required this.reason,
    required this.reasonDesc,
  });
}
