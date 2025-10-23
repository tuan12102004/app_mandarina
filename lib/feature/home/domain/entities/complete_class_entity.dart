import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';

class CompleteClassEntity {
  final int id;
  final DateTime sessionDate;
  final ClassStatus status;
  final String className;
  final String courseName;
  final String meetingLink;
  final DateTime startTime;
  final DateTime endTime;

  const CompleteClassEntity({
    required this.id,
    required this.sessionDate,
    required this.status,
    required this.className,
    required this.courseName,
    required this.meetingLink,
    required this.startTime,
    required this.endTime,
  });
}
