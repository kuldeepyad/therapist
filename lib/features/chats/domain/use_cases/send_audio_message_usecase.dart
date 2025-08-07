import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

import '../repositories/message_repository.dart';

class SendAudioMessageUsecase implements UseCase<void, SendAudioParams>{
  final MessageRepository repository;

  SendAudioMessageUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(SendAudioParams params) {
    return repository.sendAudioMessage(params.chatId,params.sentBy,params.audioFile);
  }
}

class SendAudioParams {
  final String chatId; final String sentBy; final File audioFile;

  SendAudioParams({
    required this.chatId,
    required this.sentBy,
    required this.audioFile,
  });
}
