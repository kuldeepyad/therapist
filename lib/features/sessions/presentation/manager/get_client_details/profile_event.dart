part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// class UpdateProfileEvent extends ProfileEvent {
//   final UpdateProfileParams params;
//
//    UpdateProfileEvent({required this.params});
//
//   @override
//   List<Object?> get props => [params];
// }

class GetUserEvent extends ProfileEvent {
  final String token;
  final String userId;

  GetUserEvent({
    required this.token,
    required this.userId,
  });

  @override
  List<Object?> get props => [token,userId];
}


