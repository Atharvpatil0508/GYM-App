import 'package:flutter/material.dart';
import '../../models/plan_model.dart';

class PlanService extends ChangeNotifier {
  // Dummy data with standard Indian pricing for a realistic feel
  final List<PlanModel> _plans = [
    PlanModel(
      id: '1',
      name: 'Monthly Basic',
      price: 1500,
      durationInMonths: 1,
      description: 'Access to cardio and weight training sections.',
    ),
    PlanModel(
      id: '2',
      name: 'Quarterly Pro',
      price: 4000,
      durationInMonths: 3,
      description: 'Full access + group classes + locker facility.',
    ),
    PlanModel(
      id: '3',
      name: 'Yearly Premium',
      price: 12000,
      durationInMonths: 12,
      description: 'All Pro features + personal trainer consultation + spa.',
    ),
  ];

  List<PlanModel> get plans => _plans;

  void addPlan(PlanModel plan) {
    _plans.add(plan);
    notifyListeners();
  }

  void deletePlan(String id) {
    _plans.removeWhere((plan) => plan.id == id);
    notifyListeners();
  }
}