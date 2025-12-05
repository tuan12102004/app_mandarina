import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../entities/dashboard_pending_entity.dart';
import '../repos/lesson_repository.dart';

class GetWeeklyClassroomStatsUsecase implements Usecase<DashboardPendingEntity,NoParam>{
  final LessonRepository lessonRepository;
  GetWeeklyClassroomStatsUsecase({required this.lessonRepository});
  @override
  Future<Either<Failure, DashboardPendingEntity>> call(NoParam param) async {
    return await lessonRepository.getWeeklyClassroomStats();
  }

}