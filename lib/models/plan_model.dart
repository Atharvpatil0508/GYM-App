class PlanModel {
  final String id;
  final String name;
  final double price;
  final int durationInMonths;
  final String description;

  PlanModel({
    required this.id,
    required this.name,
    required this.price,
    required this.durationInMonths,
    required this.description,
  });
}