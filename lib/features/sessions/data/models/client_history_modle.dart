import 'package:therapist/features/sessions/domain/entities/client_history_entity.dart';

class ClientHistoryModel extends ClientHistoryEntity {
  ClientHistoryModel(
      {required super.name,
      required super.age,
      required super.dateOfIntake,
      required super.familyCurrentSituation,
      required super.familyHistory,
      required super.tentativeGoalsAndPlans,
      required super.pertinentHistory,
      required super.observations,
      required super.specialNeeds,
      required super.appearance,
      required super.speech,
      required super.thoughtProcessContent,
      required super.appetite,
      required super.behavior,
      required super.orientation,
      required super.affect,
      required super.mood,
      required super.judgement,
      required super.sleep,
      required super.concern,
      required super.imageUrl,
      required super.importantNotes,
        required super.presentingProblem,
      required super.diagnostic,
      // required super.riskBehaviors
      });

  factory ClientHistoryModel.fromJson(Map<String, dynamic> json) {
    return ClientHistoryModel(
      name: json['name'] ?? "",
      age: json['age'] ?? "",
      dateOfIntake: json['dateOfIntake'] ?? "",
      familyCurrentSituation: json['familyCurrentSituation'] ?? "",
      familyHistory: json['familyHistory'] ?? "",
      tentativeGoalsAndPlans: json['presentingProblem'] ?? "",
      pertinentHistory: json['pertinentHistory'] ?? "",
      observations: json['observations'] ?? "",
      specialNeeds: json['specialNeeds'] ?? "",
      appearance: json['appearance'] ?? "",
      speech: json['speech'] ?? "",
      thoughtProcessContent: json['thoughtProcessContent'] ?? "",
      appetite: json['appetite'] ?? "",
      behavior: json['behavior'] ?? "",
      orientation: json['orientation'] ?? "",
      affect: json['affect'] ?? "",
      mood: json['mood'] ?? "",
      judgement: json['judgement'] ?? "",
      sleep: json['sleep'] ?? "",
      concern: json['concern'] ?? "",
      imageUrl: json['imageUrl'] ?? "",
      importantNotes: json['importantNotes'] ?? "",
      presentingProblem: json['presentingProblem'] ?? "",
      diagnostic: json['diagnostic'] != null ? List<String>.from(json['diagnostic']) : <String>[],

      // diagnostic: json['diagnostic'] != null ? (json['diagnostic'] as List).map((e) => DiagnosticModel.fromJson(e as Map<String, dynamic>)).toList(): <DiagnosticModel>[],
      // riskBehaviors: json['riskBehaviors'] != null ? (json['riskBehaviors'] as List).map((e) => RiskBehaviourModel.fromJson(e as Map<String, dynamic>)).toList() : <RiskBehaviourModel>[],
    );
  }

  factory ClientHistoryModel.fromEntity(ClientHistoryEntity entity) {
    return ClientHistoryModel(
      name: entity.name,
      age: entity.age,
      dateOfIntake: entity.dateOfIntake,
      familyCurrentSituation: entity.familyCurrentSituation,
      familyHistory: entity.familyHistory,
      tentativeGoalsAndPlans: entity.tentativeGoalsAndPlans,
      pertinentHistory: entity.pertinentHistory,
      observations: entity.observations,
      specialNeeds: entity.specialNeeds,
      appearance: entity.appearance,
      speech: entity.speech,
      thoughtProcessContent: entity.thoughtProcessContent,
      appetite: entity.appetite,
      behavior: entity.behavior,
      orientation: entity.orientation,
      affect: entity.affect,
      mood: entity.mood,
      judgement: entity.judgement,
      sleep: entity.sleep,
      concern: entity.concern,
      imageUrl: entity.imageUrl,
      importantNotes: entity.importantNotes,
      presentingProblem: entity.presentingProblem,
      diagnostic: entity.diagnostic,
      // riskBehaviors: entity.riskBehaviors,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'dateOfIntake': dateOfIntake,
      'familyCurrentSituation': familyCurrentSituation,
      'familyHistory': familyHistory,
      'presentingProblem': pertinentHistory,
      'pertinentHistory': pertinentHistory,
      'tentativeGoalsAndPlans': tentativeGoalsAndPlans,
      'observations': observations,
      'specialNeeds': specialNeeds,
      'appearance': appearance,
      'speech': speech,
      'thoughtProcessContent': thoughtProcessContent,
      'appetite': appetite,
      'behavior': behavior,
      'orientation': orientation,
      'affect': affect,
      'mood': mood,
      'judgement': judgement,
      'sleep': sleep,
      'concern': concern,
      'imageUrl': imageUrl,
      'importantNotes': importantNotes,
      'presentingProblem': presentingProblem,
      // 'diagnostic': diagnostic,
      // 'riskBehaviors': riskBehaviors,
    };
  }
}

class RiskBehaviourModel extends RiskBehaviorsEntity {
  RiskBehaviourModel({required super.id, required super.data});

  factory RiskBehaviourModel.fromJson(Map<String, dynamic> json) {
    return RiskBehaviourModel(
      id: json['id'] ?? "",
      data: json['data'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'data': data,
    };
  }
}

class DiagnosticModel extends DiagnosticEntity {
  DiagnosticModel({required super.id, required super.data});

  factory DiagnosticModel.fromJson(Map<String, dynamic> json) {
    return DiagnosticModel(
      id: json['id'] ?? "",
      data: json['data'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'data': data,
    };
  }
}
