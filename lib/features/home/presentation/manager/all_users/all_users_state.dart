
import 'package:equatable/equatable.dart';

import '../../../domain/entities/all_user_entity.dart';

sealed class AllUsersState extends Equatable {
  const AllUsersState();

  @override
  List<Object> get props => [];
}

class AllUsersInitial extends AllUsersState {}

class AllUsersLoading extends AllUsersState {}

class AllUsersSuccess extends AllUsersState {

  final List<AllUserEntity> allUsers;

  const AllUsersSuccess({required this.allUsers});

  @override
  List<Object> get props => [allUsers];
}

class AllUsersError extends AllUsersState {
  final int statusCode;
  final String message;

  const AllUsersError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}

