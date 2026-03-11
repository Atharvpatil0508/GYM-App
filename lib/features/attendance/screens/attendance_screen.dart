import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../attendance_service.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({Key? key}) : super(key: key);

  String _getTodayDate() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Attendance'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              'Date: ${_getTodayDate()}',
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
      body: Consumer<AttendanceService>(
        builder: (context, attendanceService, child) {
          final records = attendanceService.todayAttendance;

          if (records.isEmpty) {
            return const Center(child: Text('No members found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: record.isPresent ? 2 : 0, // Lift up if present
                color: record.isPresent ? Colors.white : Colors.grey.shade50,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: record.isPresent 
                        ? AppColors.success.withOpacity(0.1) 
                        : Colors.grey.withOpacity(0.2),
                    child: Icon(
                      Icons.person,
                      color: record.isPresent ? AppColors.success : Colors.grey,
                    ),
                  ),
                  title: Text(
                    record.memberName,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Text(record.isPresent ? 'Checked In' : 'Not Checked In'),
                  trailing: Switch(
                    value: record.isPresent,
                    activeColor: AppColors.success,
                    onChanged: (bool value) {
                      // Tap the switch to trigger the Provider!
                      attendanceService.toggleAttendance(record.memberId);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}