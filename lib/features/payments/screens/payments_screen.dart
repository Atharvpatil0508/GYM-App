import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../payment_service.dart';
import '../../../models/payment_model.dart';
import 'add_payment_screen.dart'; // Added the import for the Add Payment Screen

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({Key? key}) : super(key: key);

  // Helper to make the date look nice (DD/MM/YYYY)
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment History'),
      ),
      body: Consumer<PaymentService>(
        builder: (context, paymentService, child) {
          final payments = paymentService.payments;

          if (payments.isEmpty) {
            return const Center(child: Text('No payments recorded yet.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            itemBuilder: (context, index) {
              final payment = payments[index];
              return _buildPaymentCard(payment);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // This now navigates to your new Add Payment Screen!
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddPaymentScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildPaymentCard(PaymentModel payment) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CircleAvatar(
          backgroundColor: AppColors.success.withOpacity(0.1),
          radius: 24,
          child: const Icon(Icons.check_circle, color: AppColors.success),
        ),
        title: Text(
          payment.memberName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('${payment.planName} • ${_formatDate(payment.paymentDate)}'),
            const SizedBox(height: 4),
            Text(
              'Method: ${payment.paymentMethod}',
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
        trailing: Text(
          '+ ₹${payment.amount.toStringAsFixed(0)}',
          style: const TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 16, 
            color: AppColors.success
          ),
        ),
      ),
    );
  }
}