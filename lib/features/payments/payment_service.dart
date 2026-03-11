import 'package:flutter/material.dart';
import '../../models/payment_model.dart';

class PaymentService extends ChangeNotifier {
  // Dummy payment history data
  final List<PaymentModel> _payments = [
    PaymentModel(
      id: 'TXN1001',
      memberName: 'Rahul Sharma',
      planName: 'Yearly Premium',
      amount: 12000,
      paymentDate: DateTime.now().subtract(const Duration(days: 2)),
      paymentMethod: 'UPI',
    ),
    PaymentModel(
      id: 'TXN1002',
      memberName: 'Priya Patel',
      planName: 'Monthly Basic',
      amount: 1500,
      paymentDate: DateTime.now().subtract(const Duration(days: 5)),
      paymentMethod: 'Cash',
    ),
  ];

  List<PaymentModel> get payments => _payments;

  // Calculate total revenue for the dashboard
  double get totalRevenue {
    return _payments.fold(0, (sum, item) => sum + item.amount);
  }

  void addPayment(PaymentModel payment) {
    // Insert new payments at the top of the list
    _payments.insert(0, payment);
    notifyListeners();
  }
}