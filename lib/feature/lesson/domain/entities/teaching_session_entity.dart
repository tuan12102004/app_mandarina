import 'classroom_entity.dart';
import 'lesson_entity.dart';

class TeachingSessionEntity {
  final int? id;
  final String? date;
  final String? start;
  final String? end;
  final String? status;
  final String? content;
  final int? studentQty;
  final int? presentStudents;
  final int? absentStudents;
  final ClassroomEntity? classroom;
  final List<LessonEntity>? lessons;
  final String? exerciseFile;
  final String? videoFile;
  final String? note;

  TeachingSessionEntity({
    this.id,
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
