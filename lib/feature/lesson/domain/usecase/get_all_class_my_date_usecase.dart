import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../entities/lesson_session_entity.dart';
import '../repos/lesson_repository.dart';

class GetAllClassMyDateParams{
  final String? date;
  GetAllClassMyDateParams({this.date});
}
class GetAllClassMyDateUsecase implements Usecase<List<LessonSessionEntity>,GetAllClassMyDateParams>{
  final LessonRepository lessonRepository;
  GetAllClassMyDateUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, List<LessonSessionEntity>>> call(GetAllClassMyDateParams param) async {
    return await lessonRepository.getAllClassMyDate(
        date: param.date
    );
  }
}