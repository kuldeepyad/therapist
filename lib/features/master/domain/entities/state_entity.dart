import 'package:equatable/equatable.dart';

class StateEntity extends Equatable {
  final int stateId;
  final String stateName;
  final String location;

  const StateEntity({
    required this.stateId,
    required this.stateName,
    required this.location,
  });

  @override
  List<Object> get props => [stateId, stateName, location];
}
