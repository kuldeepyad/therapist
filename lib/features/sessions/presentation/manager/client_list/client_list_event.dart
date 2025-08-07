import 'package:equatable/equatable.dart';

sealed class ClientListEvent extends Equatable {
  const ClientListEvent();

  @override
  List<Object?> get props => [];
}

class GetClientListEvent extends ClientListEvent {
  final String token;

  const GetClientListEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
