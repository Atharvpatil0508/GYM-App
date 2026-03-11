class PaymentModel {
  final String id;
  final String memberName;
  final String planName;
  final double amount;
  final DateTime paymentDate;
  final String paymentMethod; // e.g., 'UPI', 'Cash', 'Card'

  PaymentModel({
    required this.id,
    required this.memberName,
    required this.planName,
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
  });
}