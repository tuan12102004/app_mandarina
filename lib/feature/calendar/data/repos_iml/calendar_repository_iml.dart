import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/calendar/domain/repos/calendar_repository.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/models/lesson_session_model/lesson_session_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:dartz/dartz.dart';

import '../datasource/calendar_remote_datasource.dart';

class CalendarRepositoryIml implements CalendarRepository {
  final CalendarRemoteDatasource calendarRemoteDatasource;

  CalendarRepositoryIml({required this.calendarRemoteDatasource});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> getAllScheduleOnMonth({
    required String fromDate,
    required String toDate,
  }) async {
    try {
      final result = await calendarRemoteDatasource.getAllScheduleOnMonth(
        fromDate: fromDate,
        toDate: toDate,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> getScheduleByDate({
    required String date,
    required String status,
  }) async {
    try {
      final result = await calendarRemoteDatasource.getScheduleByDate(
        date: date,
        status: status,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}