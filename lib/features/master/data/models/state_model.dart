import 'package:therapist/features/master/domain/entities/state_entity.dart';

class StateModel extends StateEntity {
  const StateModel({
    required super.stateId,
    required super.stateName,
    required super.location,
  });

  /// Factory constructor to create a StateModel from a JSON map.
  /// It robustly handles null or missing values by providing sensible defaults.
  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      // For the integer ID, default to 0 if null or missing.
      stateId: json['state_id'] as int? ?? 0,

      // For strings, default to an empty string if null or missing.
      stateName: json['state_name'] as String? ?? '',
      location: json['location'] as String? ?? '',
    );
  }

  /// Method to convert a StateModel instance back to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'state_id': stateId,
      'state_name': stateName,
      'location': location,
    };
  }
}
