import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class CalendarRepository {
  Future<Either<Failure, List<LessonSessionEntity>>> getAllScheduleOnMonth({
    required String fromDate,
    required String toDate,
  });
  Future<Either<Failure,List<LessonSessionEntity>>> getScheduleByDate({
    required String date,
    required String status
  });
}