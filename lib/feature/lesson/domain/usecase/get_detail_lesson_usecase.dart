import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/lesson_session_entity.dart';
import '../repos/lesson_repository.dart';

class GetDetailLessonUsecase implements Usecase<LessonSessionEntity, int> {
  final LessonRepository lessonRepository;

  GetDetailLessonUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, LessonSessionEntity>> call(int id) {
    return lessonRepository.getDetailLesson(id: id);
  }
}
