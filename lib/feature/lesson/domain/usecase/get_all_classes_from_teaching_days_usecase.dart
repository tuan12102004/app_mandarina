import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../entities/lesson_session_entity.dart';
import '../repos/lesson_repository.dart';

class GetAllClassesFromTeachingDaysParams {
  final String status;
  GetAllClassesFromTeachingDaysParams({required this.status});
}

class GetAllClassesFromTeachingDaysUsecase
    implements
        Usecase<List<LessonSessionEntity>,
            PaginatorParam<GetAllClassesFromTeachingDaysParams>> {
  final LessonRepository lessonRepository;

  GetAllClassesFromTeachingDaysUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> call(
      PaginatorParam<GetAllClassesFromTeachingDaysParams> param) {
    return lessonRepository.getAllClassesFromTeachingDays(
      page: param.page,
      limit: param.limit,
      status: param.param!.status,
    );
  }
}
