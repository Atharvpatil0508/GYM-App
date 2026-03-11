import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Core App Colors
import 'core/constants/app_colors.dart';

// Starting Screen
import 'features/auth/screens/login_screen.dart';

// All App Services (The Brains)
import 'features/members/member_service.dart';
import 'features/plans/plan_service.dart';
import 'features/payments/payment_service.dart';
import 'features/attendance/attendance_service.dart'; // Added Attendance Service!

void main() {
  runApp(
    // MultiProvider injects all our data services at the very top of the app tree
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MemberService()),
        ChangeNotifierProvider(create: (_) => PlanService()),
        ChangeNotifierProvider(create: (_) => PaymentService()),
        ChangeNotifierProvider(create: (_) => AttendanceService()), // Injected!
      ],
      child: const GymManagementApp(),
    ),
  );
}

class GymManagementApp extends StatelessWidget {
  const GymManagementApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Management',
      debugShowCheckedModeBanner: false,
      
      // The Global Theme for the entire app
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white, 
            fontSize: 20, 
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: AppColors.secondary,
        ),
      ),
      
      // The first screen the user sees
      home: const LoginScreen(), 
    );
  }
}