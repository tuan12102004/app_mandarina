import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../repos/lesson_repository.dart';

class UpdateClassStatusParams {
  final int lessonId;
  final String status;
  UpdateClassStatusParams({required this.status, required this.lessonId});
}
class UpdateClassStatusUsecase implements Usecase<bool,UpdateClassStatusParams>{
  final LessonRepository lessonRepository;
  UpdateClassStatusUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateClassStatusParams param) async {
    return lessonRepository.updateClassStatus(lessonId: param.lessonId, status: param.status);
  }
}