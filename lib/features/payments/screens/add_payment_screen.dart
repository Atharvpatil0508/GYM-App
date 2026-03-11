import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/custom_button.dart';
import '../../../models/payment_model.dart';
import '../payment_service.dart';

class AddPaymentScreen extends StatefulWidget {
  const AddPaymentScreen({Key? key}) : super(key: key);

  @override
  State<AddPaymentScreen> createState() => _AddPaymentScreenState();
}

class _AddPaymentScreenState extends State<AddPaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  
  String _selectedMethod = 'UPI'; 
  String _selectedPlan = 'Monthly Basic';
  bool _isLoading = false;

  final List<String> _methods = ['UPI', 'Cash', 'Card', 'Bank Transfer'];
  final List<String> _plans = ['Monthly Basic', 'Quarterly Pro', 'Yearly Premium'];

  void _recordPayment() async {
    if (_nameController.text.isEmpty || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter member name and amount')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulating API network delay
    await Future.delayed(const Duration(seconds: 1));

    final newPayment = PaymentModel(
      id: 'TXN${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
      memberName: _nameController.text,
      planName: _selectedPlan,
      amount: double.tryParse(_amountController.text) ?? 0.0,
      paymentDate: DateTime.now(),
      paymentMethod: _selectedMethod,
    );

    if (mounted) {
      // Send the payment to the Provider Brain!
      Provider.of<PaymentService>(context, listen: false).addPayment(newPayment);

      setState(() {
        _isLoading = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment recorded successfully!')),
      );
      Navigator.pop(context); // Go back to the payments list
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Record Payment')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Transaction Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              
              CustomTextField(
                label: 'Member Name', 
                hintText: 'e.g. Rahul Sharma', 
                controller: _nameController, 
                prefixIcon: Icons.person_outline
              ),
              const SizedBox(height: 12),
              
              CustomTextField(
                label: 'Amount Paid (₹)', 
                hintText: 'e.g. 1500', 
                controller: _amountController, 
                keyboardType: TextInputType.number, 
                prefixIcon: Icons.currency_rupee
              ),
              const SizedBox(height: 24),
              
              const Text('Associated Plan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 8),
              _buildDropdown(
                value: _selectedPlan, 
                items: _plans, 
                onChanged: (val) => setState(() => _selectedPlan = val!)
              ),
              
              const SizedBox(height: 24),
              
              const Text('Payment Method', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 8),
              _buildDropdown(
                value: _selectedMethod, 
                items: _methods, 
                onChanged: (val) => setState(() => _selectedMethod = val!)
              ),

              const SizedBox(height: 48),
              CustomButton(text: 'RECORD PAYMENT', isLoading: _isLoading, onPressed: _recordPayment),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable dropdown widget to maintain our premium UI look
  Widget _buildDropdown({required String value, required List<String> items, required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      value: value,
      icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300, width: 1)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
      ),
      items: items.map((String item) {
        return DropdownMenuItem<String>(value: item, child: Text(item, style: const TextStyle(color: AppColors.textPrimary)));
      }).toList(),
      onChanged: onChanged,
    );
  }
}