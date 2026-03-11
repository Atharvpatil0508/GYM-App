import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Added Provider import
import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/custom_button.dart';
import '../../../models/member_model.dart'; // Added Model import
import '../member_service.dart'; // Added Service import

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({Key? key}) : super(key: key);

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  
  String _selectedPlan = 'Monthly Basic'; 
  bool _isLoading = false;

  final List<String> _plans = ['Monthly Basic', 'Quarterly Pro', 'Yearly Premium'];

  void _saveMember() async {
    // Basic validation check
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in Name and Phone')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1)); // Simulating API

    // Calculate expiry date based on the plan chosen
    DateTime now = DateTime.now();
    DateTime expiry;
    if (_selectedPlan == 'Monthly Basic') {
      expiry = now.add(const Duration(days: 30));
    } else if (_selectedPlan == 'Quarterly Pro') {
      expiry = now.add(const Duration(days: 90));
    } else {
      expiry = now.add(const Duration(days: 365));
    }

    // Create the new member blueprint
    final newMember = MemberModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // Unique ID
      name: _nameController.text,
      phone: _phoneController.text,
      planName: _selectedPlan,
      joinDate: now,
      expiryDate: expiry,
      isActive: true,
    );

    if (mounted) {
      // Send the new member to the Provider Brain!
      Provider.of<MemberService>(context, listen: false).addMember(newMember);

      setState(() {
        _isLoading = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Member added successfully!')),
      );
      Navigator.pop(context); // Go back to the list
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Member')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Personal Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              CustomTextField(label: 'Full Name', hintText: 'e.g. Rahul Sharma', controller: _nameController, prefixIcon: Icons.person_outline),
              const SizedBox(height: 12),
              CustomTextField(label: 'Phone Number', hintText: '+91 9876543210', controller: _phoneController, keyboardType: TextInputType.phone, prefixIcon: Icons.phone_outlined),
              const SizedBox(height: 12),
              CustomTextField(label: 'Age', hintText: 'e.g. 25', controller: _ageController, keyboardType: TextInputType.number, prefixIcon: Icons.cake_outlined),
              const SizedBox(height: 32),
              const Text('Membership Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              _buildPlanDropdown(),
              const SizedBox(height: 48),
              CustomButton(text: 'SAVE MEMBER', isLoading: _isLoading, onPressed: _saveMember),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Plan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedPlan,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300, width: 1)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
          ),
          items: _plans.map((String plan) {
            return DropdownMenuItem<String>(value: plan, child: Text(plan, style: const TextStyle(color: AppColors.textPrimary)));
          }).toList(),
          onChanged: (String? newValue) {
            setState(() { _selectedPlan = newValue!; });
          },
        ),
      ],
    );
  }
}