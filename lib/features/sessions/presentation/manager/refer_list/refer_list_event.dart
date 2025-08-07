import 'package:equatable/equatable.dart';

sealed class ReferListEvent extends Equatable {
  const ReferListEvent();

  @override
  List<Object?> get props => [];
}

class GetReferListEvent extends ReferListEvent {
  final String token;

  const GetReferListEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
