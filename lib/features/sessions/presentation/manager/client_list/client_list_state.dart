import 'package:equatable/equatable.dart';

import '../../../domain/entities/client_entity.dart';

sealed class ClientListState extends Equatable {
  const ClientListState();
  @override
  List<Object> get props => [];
}

class ClientListInitial extends ClientListState {}

class ClientListLoading extends ClientListState {}

class ClientListSuccess extends ClientListState {
  final List<ClientEntity> clientList;

  const ClientListSuccess({required this.clientList});

  @override
  List<Object> get props => [clientList];
}

class ClientListError extends ClientListState {
  final int statusCode;
  final String message;

  const ClientListError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}