import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/calendar_repository.dart';

class GetScheduleByDateParams {
  final String date;
  final String status;

  GetScheduleByDateParams({required this.date, required this.status});
}

class GetScheduleByDateUsecase
    implements Usecase<List<LessonSessionEntity>, GetScheduleByDateParams> {
  final CalendarRepository calendarRepository;

  GetScheduleByDateUsecase({required this.calendarRepository});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> call(
      GetScheduleByDateParams param) async {
    return await calendarRepository.getScheduleByDate(
      date: param.date,
      status: param.status,
    );
  }
}
