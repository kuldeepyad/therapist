part of 'chats_bloc.dart';

sealed class ChatsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}



class GetChatsForUserEvent extends ChatsEvent {
  final String therapist;

  GetChatsForUserEvent({required this.therapist});

  @override
  List<Object?> get props => [therapist];
}


