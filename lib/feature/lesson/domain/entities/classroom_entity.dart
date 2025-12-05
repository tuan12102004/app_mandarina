import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/schedule_entity.dart';

class ClassroomEntity {
  final int? id;
  final String? imageUrl;
  final String? code;
  final String? name;
  final String? level;
  final String? linkMeet;
  final String? status;
  final String? maxStudents;
  final List<ScheduleEntity>? schedule;

  ClassroomEntity({
    this.id,
    this.imageUrl,
    this.code,
    this.name,
    this.level,
    this.linkMeet,
    this.status,
    this.maxStudents,
    this.schedule,
  });
}