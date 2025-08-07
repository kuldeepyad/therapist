class ClientHistoryEntity {
  final String name;
  final String age;
  final String dateOfIntake;
  final String familyCurrentSituation;
  final String familyHistory;
  final String presentingProblem;
  final String tentativeGoalsAndPlans;
  final String pertinentHistory;
  final String observations;
  final String specialNeeds;
  final String appearance;
  final String speech;
  final String thoughtProcessContent;
  final String appetite;
  final String behavior;
  final String orientation;
  final String affect;
  final String mood;
  final String judgement;
  final String sleep;
  final String concern;
  final String imageUrl;
  final String importantNotes;
  final List<String> diagnostic;
  // final List<RiskBehaviorsEntity> riskBehaviors;

  const ClientHistoryEntity({
    required this.name,
    required this.age,
    required this.dateOfIntake,
    required this.familyCurrentSituation,
    required this.familyHistory,
    required this.presentingProblem,
    required this.tentativeGoalsAndPlans,
    required this.pertinentHistory,
    required this.observations,
    required this.specialNeeds,
    required this.appearance,
    required this.speech,
    required this.thoughtProcessContent,
    required this.appetite,
    required this.behavior,
    required this.orientation,
    required this.affect,
    required this.mood,
    required this.judgement,
    required this.sleep,
    required this.concern,
    required this.imageUrl,
    required this.importantNotes,
    required this.diagnostic,
    // required this.riskBehaviors,
  });
}

class RiskBehaviorsEntity {
  final String id;
  final String data;

  const RiskBehaviorsEntity({
    required this.id,
    required this.data,
  });
}

class DiagnosticEntity {
  final String id;
  final String data;

  const DiagnosticEntity({
    required this.id,
    required this.data,
  });
}
