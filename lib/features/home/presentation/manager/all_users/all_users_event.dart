
import 'package:equatable/equatable.dart';

sealed class AllUsersEvent extends Equatable {
  const AllUsersEvent();

  @override
  List<Object?> get props => [];
}

class GetAllUsersEvent extends AllUsersEvent {
  final String token;
  
  const GetAllUsersEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}