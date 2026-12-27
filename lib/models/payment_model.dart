// Why: Records payment method, status, and transaction metadata linked to an order.
class PaymentModel {
  final String id;
  final String orderId;
  final String userId;
  final double amount;
  final String paymentMethod;
  final String paymentStatus;
  final String transactionId;
  final DateTime paymentDate;

  const PaymentModel({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.amount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.transactionId,
    required this.paymentDate,
  });

  // Why: JSON helpers prepare the model for payment API integration.
  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      userId: json['userId'] as String,
      amount: (json['amount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      paymentStatus: json['paymentStatus'] as String,
      transactionId: json['transactionId'] as String,
      paymentDate: DateTime.parse(json['paymentDate'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'orderId': orderId,
        'userId': userId,
        'amount': amount,
        'paymentMethod': paymentMethod,
        'paymentStatus': paymentStatus,
        'transactionId': transactionId,
        'paymentDate': paymentDate.toIso8601String(),
      };
}
