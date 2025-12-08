import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/calendar_repository.dart';

class GetAllScheduleOnMonthParams {
  final String fromDate;
  final String toDate;

  GetAllScheduleOnMonthParams({required this.fromDate, required this.toDate});
}

class GetAllScheduleOnMonthUsecase
    implements Usecase<List<LessonSessionEntity>, GetAllScheduleOnMonthParams> {
  final CalendarRepository calendarRepository;

  GetAllScheduleOnMonthUsecase({required this.calendarRepository});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> call(
      GetAllScheduleOnMonthParams param) async {
    return await calendarRepository.getAllScheduleOnMonth(
        fromDate: param.fromDate, toDate: param.toDate);
  }
}
