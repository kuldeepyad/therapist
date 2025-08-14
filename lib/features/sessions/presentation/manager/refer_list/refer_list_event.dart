import 'package:equatable/equatable.dart';

sealed class ReferListEvent extends Equatable {
  const ReferListEvent();

  @override
  List<Object?> get props => [];
}

class GetReferListEvent extends ReferListEvent {
  final String token;
  final String therapistId;

  const GetReferListEvent({
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token];
}
