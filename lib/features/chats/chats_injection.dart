import 'package:get_it/get_it.dart';
import 'package:therapist/features/chats/data/data_sources/chats_remote_data_source.dart';
import 'package:therapist/features/chats/data/data_sources/message_remote_data_source.dart';
import 'package:therapist/features/chats/data/repositories/chats_repository_impl.dart';
import 'package:therapist/features/chats/data/repositories/message_repository_impl.dart';
import 'package:therapist/features/chats/domain/repositories/chats_repository.dart';
import 'package:therapist/features/chats/domain/repositories/message_repository.dart';
import 'package:therapist/features/chats/domain/use_cases/check_create_chat_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/end_chat_session_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/get_chats_use_case.dart';
import 'package:therapist/features/chats/domain/use_cases/get_messages_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/read_messages_use_case.dart';
import 'package:therapist/features/chats/domain/use_cases/send_audio_message_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/send_image_message_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/send_text_message_use_case.dart';
import 'package:therapist/features/chats/domain/use_cases/start_chat_session_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/toggle_live_status_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/update_chat_session_usecase.dart';
import 'package:therapist/features/chats/presentation/bloc/chat_session/chat_session_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/chats/chats_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/messages/messages_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/read_message/read_message_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/send_message/send_message_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/toggle_live_status/toggle_live_status_bloc.dart';

import 'presentation/bloc/chat_details/chat_details_bloc.dart';

final sl = GetIt.instance;

void initChat() {
  /// Chat Use Cases Injection

  sl.registerLazySingleton<StartChatSessionUsecase>(
      () => StartChatSessionUsecase(repository: sl.call()));
  sl.registerLazySingleton<EndChatSessionUsecase>(
      () => EndChatSessionUsecase(repository: sl.call()));

  sl.registerLazySingleton<CheckOrCreateChatUsecase>(
      () => CheckOrCreateChatUsecase(repository: sl.call()));

  sl.registerLazySingleton<UpdateChatSessionUsecase>(
      () => UpdateChatSessionUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetChatsForUserUsecase>(
      () => GetChatsForUserUsecase(repository: sl.call()));

  sl.registerLazySingleton<ToggleLiveStatusUsecase>(
      () => ToggleLiveStatusUsecase(repository: sl.call()));

  /// Chat Repository Injection
  sl.registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImpl(remoteDataSource: sl.call()));

  /// Chat Data sources Injection
  sl.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(firestore: sl.call(), client: sl.call()));

  /// Chat Bloc Injection
  sl.registerFactory(() => ChatSessionBloc(
      startChatSessionUsecase: sl.call(), endChatSessionUsecase: sl.call()));
  sl.registerFactory(() => ChatDetailsBloc(
      checkOrCreateChat: sl.call(), updateChatSessionUsecase: sl.call()));
  sl.registerFactory(() => ChatsBloc(getChatsForUserUsecase: sl.call()));

  /// Messages Use Cases Injection
  sl.registerLazySingleton<GetMessagesUsecase>(
      () => GetMessagesUsecase(repository: sl.call()));
  sl.registerLazySingleton<SendTextMessageUsecase>(
      () => SendTextMessageUsecase(repository: sl.call()));
  sl.registerLazySingleton<SendImageMessageUsecase>(
      () => SendImageMessageUsecase(repository: sl.call()));
  sl.registerLazySingleton<SendAudioMessageUsecase>(
      () => SendAudioMessageUsecase(repository: sl.call()));

  sl.registerLazySingleton<ReadMessagesUsecase>(
      () => ReadMessagesUsecase(repository: sl.call()));

  /// Messages Repository Injection
  sl.registerLazySingleton<MessageRepository>(
      () => MessageRepositoryImpl(remoteDataSource: sl.call()));

  /// Messages Data sources Injection
  sl.registerLazySingleton<MessageRemoteDataSource>(() =>
      MessageRemoteDataSourceImpl(
          firestore: sl.call(), firebaseStorage: sl.call()));

  /// Messages Bloc Injection
  sl.registerFactory(() => MessagesBloc(getMessagesUsecase: sl.call()));
  sl.registerFactory(() => ReadMessageBloc(readMessagesUsecase: sl.call()));
  sl.registerFactory(
      () => ToggleLiveStatusBloc(toggleLiveStatusUsecase: sl.call()));
  sl.registerFactory(() => SendMessageBloc(
      sendTextMessageUsecase: sl.call(),
      sendImageMessageUsecase: sl.call(),
      sendAudioMessageUsecase: sl.call()));
}
