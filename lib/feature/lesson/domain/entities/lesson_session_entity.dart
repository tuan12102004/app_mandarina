import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import '../../../course_lessons/domain/entities/course_lesson_entity.dart';
import 'classroom_entity.dart';

class LessonSessionEntity {
  final int? id;
  final DateTime? date;
  final String? start;
  final String? end;
  final String? status;
  final String? content;

  final int? studentQty;
  final int? presentStudents;
  final int? absentStudents;

  final ClassroomEntity? classroom;

  final List<AttendanceStudentEntity>? attendanceStudent;

  final List<CourseLessonEntity>? lessons;

  final String? exerciseFile;
  final String? videoFile;
  final String? note;

  LessonSessionEntity({
    this.id,
    this.attendanceStudent,
    this.date,
    this.start,
    this.end,
    this.status,
    this.content,
    this.studentQty,
    this.presentStudents,
    this.absentStudents,
    this.classroom,
    this.lessons,
    this.exerciseFile,
    this.videoFile,
    this.note,
  });
}
