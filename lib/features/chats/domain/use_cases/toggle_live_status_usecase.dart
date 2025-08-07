import 'package:therapist/features/chats/domain/repositories/chats_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class ToggleLiveStatusUsecase implements UseCase<bool, ToggleLiveStatusParams> {
  final ChatRepository repository;

  ToggleLiveStatusUsecase({required this.repository});

  @override
  Future<Either<Failure, bool>> call(ToggleLiveStatusParams params) {
    return repository.toggleLiveStatus(
        params.token, params.therapistId, params.liveStatus);
  }
}

class ToggleLiveStatusParams {
  final String token;
  final String therapistId;
  final bool liveStatus;

  ToggleLiveStatusParams({
    required this.token,
    required this.therapistId,
    required this.liveStatus,
  });
}
