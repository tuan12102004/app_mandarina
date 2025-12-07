import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../course_lessons/domain/entities/course_lesson_entity.dart';
import '../entities/attendance_student_entity.dart';
import '../entities/dashboard_pending_entity.dart';
import '../entities/lesson_session_entity.dart';

abstract interface class LessonRepository {
  Future<Either<Failure,List<LessonSessionEntity>>> getClassByDate({
    required String date,
    required int page,
    required int limit,
    required String status,
  });

  Future<Either<Failure,List<LessonSessionEntity>>> getAllClassesFromTeachingDays({
    required int page,
    required int limit,
    required String status,
  });

  Future<Either<Failure, List<AttendanceStudentEntity>>> getAllStudent({
    required int id,
    required String? search,
    required String? status,
  });

  Future<Either<Failure, bool>> saveAttendance(
      {required int id, required List<AttendanceStudentEntity> students});

  Future<Either<Failure, LessonSessionEntity>> getDetailLesson(
      {required int id});

  Future<Either<Failure, DashboardPendingEntity>> getWeeklyClassroomStats();

  Future<Either<Failure, bool>> updateClassStatus(
      {required int lessonId, required String status});

  Future<Either<Failure, bool>> updateMyClass({
    required int? lessonId,
    required String? exerciseFileName,
    required String? videoFileName,
    required String? note,
    required List<CourseLessonEntity>? lessonIds,
  });
}
