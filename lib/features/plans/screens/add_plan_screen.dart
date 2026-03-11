import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/custom_button.dart';
import '../../../models/plan_model.dart';
import '../plan_service.dart';

class AddPlanScreen extends StatefulWidget {
  const AddPlanScreen({Key? key}) : super(key: key);

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  
  bool _isLoading = false;

  void _savePlan() async {
    // Basic validation
    if (_nameController.text.isEmpty || 
        _priceController.text.isEmpty || 
        _durationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulating API save delay
    await Future.delayed(const Duration(seconds: 1));

    // Create the new plan object
    final newPlan = PlanModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // Unique ID
      name: _nameController.text,
      price: double.tryParse(_priceController.text) ?? 0.0,
      durationInMonths: int.tryParse(_durationController.text) ?? 1,
      description: _descriptionController.text.isEmpty 
          ? 'Standard gym access' 
          : _descriptionController.text,
    );

    if (mounted) {
      // Send the new plan to the Provider Brain!
      Provider.of<PlanService>(context, listen: false).addPlan(newPlan);

      setState(() {
        _isLoading = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Plan created successfully!')),
      );
      Navigator.pop(context); // Go back to the plans list
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _durationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Plan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Plan Details', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)
              ),
              const SizedBox(height: 16),
              
              CustomTextField(
                label: 'Plan Name', 
                hintText: 'e.g. 6-Month Elite', 
                controller: _nameController, 
                prefixIcon: Icons.card_membership
              ),
              const SizedBox(height: 12),
              
              CustomTextField(
                label: 'Price (₹)', 
                hintText: 'e.g. 7500', 
                controller: _priceController, 
                keyboardType: TextInputType.number, 
                prefixIcon: Icons.currency_rupee
              ),
              const SizedBox(height: 12),
              
              CustomTextField(
                label: 'Duration (in Months)', 
                hintText: 'e.g. 6', 
                controller: _durationController, 
                keyboardType: TextInputType.number, 
                prefixIcon: Icons.calendar_month
              ),
              const SizedBox(height: 12),
              
              CustomTextField(
                label: 'Description / Features', 
                hintText: 'e.g. Includes cardio, weights, and sauna', 
                controller: _descriptionController, 
                prefixIcon: Icons.description_outlined
              ),
              
              const SizedBox(height: 48),
              CustomButton(
                text: 'SAVE PLAN', 
                isLoading: _isLoading, 
                onPressed: _savePlan
              ),
            ],
          ),
        ),
      ),
    );
  }
}