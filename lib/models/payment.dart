class Payment {
  final String paymentId;
  final String tenantId;
  final String propertyId;
  final double amount;
  final String paymentMethod;
  final String paymentStatus; // 'pending', 'completed', 'failed'
  final DateTime paymentDate;

  Payment({
    required this.paymentId,
    required this.tenantId,
    required this.propertyId,
    required this.amount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.paymentDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'paymentId': paymentId,
      'tenantId': tenantId,
      'propertyId': propertyId,
      'amount': amount,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'paymentDate': paymentDate.toIso8601String(),
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      paymentId: map['paymentId'] ?? '',
      tenantId: map['tenantId'] ?? '',
      propertyId: map['propertyId'] ?? '',
      amount: (map['amount'] ?? 0.0).toDouble(),
      paymentMethod: map['paymentMethod'] ?? '',
      paymentStatus: map['paymentStatus'] ?? 'pending',
      paymentDate: DateTime.parse(map['paymentDate'] ?? DateTime.now().toIso8601String()),
    );
  }
}
