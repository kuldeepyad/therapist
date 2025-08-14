import 'package:equatable/equatable.dart';

sealed class ClientListEvent extends Equatable {
  const ClientListEvent();

  @override
  List<Object?> get props => [];
}

class GetClientListEvent extends ClientListEvent {
  final String token;
  final String therapistId;

  const GetClientListEvent({
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token,therapistId];
}
