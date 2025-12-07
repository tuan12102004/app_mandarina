import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../entities/lesson_session_entity.dart';
import '../repos/lesson_repository.dart';

class GetAllClassTodayParams {
  final String date;
  final String status;

  GetAllClassTodayParams({
    required this.date,
    required this.status,
  });
}
class GetAllClassTodayUsecase
    implements
        Usecase<List<LessonSessionEntity>,
            PaginatorParam<GetAllClassTodayParams>> {
  final LessonRepository lessonRepository;

  GetAllClassTodayUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> call(
      PaginatorParam<GetAllClassTodayParams> param) async {
    return await lessonRepository.getClassByDate(
      date: param.param!.date,
      status: param.param!.status,
      page: param.page,
      limit: param.limit,
    );
  }
}
