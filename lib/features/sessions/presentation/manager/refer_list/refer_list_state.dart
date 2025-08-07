import 'package:equatable/equatable.dart';
import 'package:therapist/features/sessions/domain/entities/refer_entity.dart';

sealed class ReferListState extends Equatable {
  const ReferListState();
  @override
  List<Object> get props => [];
}

class ReferListInitial extends ReferListState {}

class ReferListLoading extends ReferListState {}

class ReferListSuccess extends ReferListState {
  final List<ReferEntity> referList;

  const ReferListSuccess({required this.referList});

  @override
  List<Object> get props => [referList];
}

class ReferListError extends ReferListState {
  final int statusCode;
  final String message;

  const ReferListError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}