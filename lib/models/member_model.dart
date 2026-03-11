class MemberModel {
  final String id;
  final String name;
  final String phone;
  final String planName;
  final DateTime joinDate;
  final DateTime expiryDate;
  final bool isActive;

  MemberModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.planName,
    required this.joinDate,
    required this.expiryDate,
    required this.isActive,
  });

  // This will be used later when we fetch real data from your backend API
  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      planName: json['planName'] ?? 'Unknown Plan',
      joinDate: DateTime.parse(json['joinDate']),
      expiryDate: DateTime.parse(json['expiryDate']),
      isActive: json['isActive'] ?? false,
    );
  }
}