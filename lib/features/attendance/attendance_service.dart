import 'package:flutter/material.dart';
import '../../models/attendance_model.dart';

class AttendanceService extends ChangeNotifier {
  // Generating a dummy list of today's attendance for the UI
  final List<AttendanceModel> _todayAttendance = [
    AttendanceModel(memberId: '1', memberName: 'Rahul Sharma', date: DateTime.now(), isPresent: true),
    AttendanceModel(memberId: '2', memberName: 'Priya Patel', date: DateTime.now(), isPresent: false),
    AttendanceModel(memberId: '3', memberName: 'Amit Singh', date: DateTime.now(), isPresent: false),
    AttendanceModel(memberId: '4', memberName: 'Neha Gupta', date: DateTime.now(), isPresent: true),
  ];

  List<AttendanceModel> get todayAttendance => _todayAttendance;

  // This function finds a member by ID and flips their present/absent status
  void toggleAttendance(String memberId) {
    final index = _todayAttendance.indexWhere((record) => record.memberId == memberId);
    if (index != -1) {
      _todayAttendance[index].isPresent = !_todayAttendance[index].isPresent;
      notifyListeners(); // Tell the UI to update the checkmark!
    }
  }
}