class AttendanceModel {
  final String memberId;
  final String memberName;
  final DateTime date;
  bool isPresent; // This is not final because we want to toggle it!

  AttendanceModel({
    required this.memberId,
    required this.memberName,
    required this.date,
    this.isPresent = false,
  });
}