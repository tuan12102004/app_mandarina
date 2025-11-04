import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';

class ClassEntity {
  final int id;
  final String? imageUrl;
  final ClassStatus? status;
  final String? className;
  final String? classCode;
  final String? courseName;
  final String? meetingLink;
  final DateTime? startTime;
  final DateTime? endTime;
  final DateTime? sessionDate;
  final int? studentCount;

  const ClassEntity({
    required this.id,
    required this.imageUrl,
    required this.status,
    required this.className,
    required this.classCode,
    required this.courseName,
    required this.meetingLink,
    required this.studentCount,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
  });
}
