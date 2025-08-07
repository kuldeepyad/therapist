import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

import '../repositories/message_repository.dart';

class SendImageMessageUsecase implements UseCase<void, SendImageParams>{
  final MessageRepository repository;

  SendImageMessageUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(SendImageParams params) {
    return repository.sendImageMessage(params.chatId,params.sentBy,params.imageFile);
  }
}

class SendImageParams {
  final String chatId; final String sentBy; final File imageFile;

  SendImageParams({
    required this.chatId,
    required this.sentBy,
    required this.imageFile,
  });
}
