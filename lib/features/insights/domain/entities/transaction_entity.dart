import 'package:equatable/equatable.dart';

/// Represents the direction of the transaction (Debit/Credit).
enum TransactionDirection {
  debit,
  credit,
  unknown; // Fallback for unexpected values

  static TransactionDirection fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'debit':
        return debit;
      case 'credit':
        return credit;
      default:
        return unknown;
    }
  }
}

/// Represents the type of the transaction.
enum TransactionType {
  post,
  refund,
  payout,
  unknown; // Fallback

  static TransactionType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'post':
        return post;
      case 'refund':
        return refund;
      case 'payout':
        return payout;
      default:
        return unknown;
    }
  }
}

/// Represents the payment status of the transaction.
enum TransactionStatus {
  captured,
  authorized,
  pending,
  failed,
  unknown; // Fallback

  static TransactionStatus fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'captured':
        return captured;
      case 'authorized':
        return authorized;
      case 'pending':
        return pending;
      case 'failed':
        return failed;
      default:
        return unknown;
    }
  }
}

class TransactionEntity extends Equatable {
  final String id;
  final String orderId;
  final String paymentId;
  final double amount;
  final String appointmentId;
  final String userId;
  final String therapistId;
  final String name;
  final TransactionDirection direction; // Using enum
  final DateTime date;
  final String time; // Storing as String as per JSON
  final TransactionType type; // Using enum
  final TransactionStatus status; // Using enum
  final double therapistEarning;

  const TransactionEntity({
    required this.id,
    required this.orderId,
    required this.paymentId,
    required this.amount,
    required this.appointmentId,
    required this.userId,
    required this.therapistId,
    required this.name,
    required this.direction,
    required this.date,
    required this.time,
    required this.type,
    required this.status,
    required this.therapistEarning,
  });

  @override
  List<Object?> get props => [
    id,
    orderId,
    paymentId,
    amount,
    appointmentId,
    userId,
    therapistId,
    name,
    direction,
    date,
    time,
    type,
    status,
    therapistEarning,
  ];
}