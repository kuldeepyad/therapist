// In earning_entity.dart

class EarningEntity {
  final double totalEarnings;
  final double receivedAmount;        // CHANGED from int to double
  final double dueAmount;
  final double appointmentsCount;     // CHANGED from int to double
  final double preconsultationsCount; // CHANGED from int to double
  final double liveChatCount;         // CHANGED from int to double

  EarningEntity({
    required this.totalEarnings,
    required this.receivedAmount,
    required this.dueAmount,
    required this.appointmentsCount,
    required this.preconsultationsCount,
    required this.liveChatCount,
  });
}