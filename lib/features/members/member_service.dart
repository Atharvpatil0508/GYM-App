import 'package:flutter/material.dart';
import '../../models/member_model.dart';

// ChangeNotifier gives this class the ability to say "notifyListeners()"
class MemberService extends ChangeNotifier {
  
  // We start with our dummy data here so the screen isn't empty
  final List<MemberModel> _members = [
    MemberModel(
      id: '1',
      name: 'Rahul Sharma',
      phone: '+91 9876543210',
      planName: 'Yearly Pro',
      joinDate: DateTime.now().subtract(const Duration(days: 120)),
      expiryDate: DateTime.now().add(const Duration(days: 245)),
      isActive: true,
    ),
    MemberModel(
      id: '2',
      name: 'Priya Patel',
      phone: '+91 8765432109',
      planName: 'Monthly Basic',
      joinDate: DateTime.now().subtract(const Duration(days: 40)),
      expiryDate: DateTime.now().subtract(const Duration(days: 10)),
      isActive: false,
    ),
  ];

  // A public getter to allow screens to read the list
  List<MemberModel> get members => _members;

  // The function to add a new member
  void addMember(MemberModel newMember) {
    _members.add(newMember);
    
    // THIS IS THE MAGIC LINE! 
    // It tells any screen looking at this data to instantly rebuild.
    notifyListeners(); 
  }
}