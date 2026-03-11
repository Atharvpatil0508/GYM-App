import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import '../../../core/constants/app_colors.dart';

// Screens
import '../../auth/screens/login_screen.dart';
import '../../members/screens/members_list_screen.dart';
import '../../plans/screens/plans_screen.dart';
import '../../payments/screens/payments_screen.dart';
import '../../attendance/screens/attendance_screen.dart'; // Added Attendance import!

// Services
import '../../payments/payment_service.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Reading the real total revenue from the PaymentService
    final totalRevenue = context.watch<PaymentService>().totalRevenue;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Overview',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            
            // Stats Grid
            Row(
              children: [
                Expanded(child: _buildStatCard('Total Members', '156', Icons.people, AppColors.primary)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard('Active Plans', '142', Icons.check_circle, AppColors.success)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildStatCard('Expiring Soon', '14', Icons.warning, AppColors.warning)),
                const SizedBox(width: 16),
                // Displaying dynamic revenue from the provider
                Expanded(child: _buildStatCard('Revenue', '₹${totalRevenue.toStringAsFixed(0)}', Icons.currency_rupee, AppColors.textPrimary)),
              ],
            ),
            
            const SizedBox(height: 32),
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Navigation Menu - All 4 buttons are now fully functional!
            _buildMenuTile(context, 'Manage Members', Icons.group_add, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MembersListScreen()));
            }),
            _buildMenuTile(context, 'Membership Plans', Icons.card_membership, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PlansScreen()));
            }),
            _buildMenuTile(context, 'Attendance', Icons.calendar_today, () {
              // Now navigates directly to your new Attendance Screen!
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AttendanceScreen()));
            }),
            _buildMenuTile(context, 'Payments', Icons.payment, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentsScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
        tileColor: Colors.white,
      ),
    );
  }
}