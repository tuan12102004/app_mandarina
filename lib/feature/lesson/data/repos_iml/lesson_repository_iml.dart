import 'package:app_madarin_3081_staff/feature/lesson/data/models/attendance_student_model/attendance_student_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/models/dashboard_pending_model/dashboard_pending_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/models/lesson_session_model/lesson_session_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/dashboard_pending_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/repos/lesson_repository.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/datasource/lesson_remote_datasource.dart';
import '../../../course_lessons/domain/entities/course_lesson_entity.dart';


class LessonRepositoryImpl implements LessonRepository {
  final LessonRemoteDatasource lessonRemoteDatasource;

  LessonRepositoryImpl({required this.lessonRemoteDatasource});

  Failure _mapError(error) {
    return error is Failure ? error : Failure(err: error.toString());
  }
  
  @override
  Future<Either<Failure, LessonSessionEntity>> getDetailLesson({
    required int id,
  }) async {
    try {
      final result = await lessonRemoteDatasource.getDetailLesson(id: id);
      return Right(result.toEntity);
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure, DashboardPendingEntity>>
      getWeeklyClassroomStats() async {
    try {
      final result = await lessonRemoteDatasource.getWeeklyClassroomStats();
      return Right(result.toEntity);
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure, bool>> updateMyClass({
    required int? lessonId,
    required String? exerciseFileName,
    required String? videoFileName,
    required String? note,
    required List<CourseLessonEntity>? lessonIds,
  }) async {
    try {
      final result = await lessonRemoteDatasource.updateMyClass(
        lessonId: lessonId,
        exerciseFileName: exerciseFileName,
        videoFileName: videoFileName,
        note: note,
        lessonIds: lessonIds,
      );
      return Right(result);
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceStudentEntity>>> getAllStudent(
      {required int id, required String? search, required String? status}) async {
    try {
      final result = await lessonRemoteDatasource.getAllStudent(
          id: id, search: search, status: status);
      return Right(result.map((value) => value.toEntity).toList());
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure, bool>> saveAttendance({
    required int id,
    required List<AttendanceStudentEntity> students,
  }) async {
    try {
      final result = await lessonRemoteDatasource.saveAttendance(
        id: id,
        students: students.map((e) => e.toModel).toList(),
      );
      return Right(result);
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure, bool>> updateClassStatus({required int lessonId, required String status}) async {
    try {
      final result = await lessonRemoteDatasource.updateClassStatus(lessonId: lessonId, status: status);
      return Right(result);
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure,List<LessonSessionEntity>>> getAllClassesFromTeachingDays({required int page, required int limit,required String status}) async {
    try {
      final result = await lessonRemoteDatasource.getAllClassesFromTeachingDays(page: page, limit: limit, status: status);
      return Right(
          result.map((e) => e.toEntity).toList());
    } catch (error) {
      return Left(_mapError(error));
    }
  }

  @override
  Future<Either<Failure,List<LessonSessionEntity>>> getClassByDate({required String date, required int page, required int limit,required String status}) async {
    try {
      final result = await lessonRemoteDatasource.getClassByDate(date: date, page: page, limit: limit, status: status);
      return Right(result.map((e) => e.toEntity).toList());
    } catch (error) {
      return Left(_mapError(error));
    }
  }}
