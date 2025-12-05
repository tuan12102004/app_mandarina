import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/lesson_entity.dart';
import '../repos/lesson_repository.dart';

class UpdateClassLessonParams {
  final int id;
  final String? exerciseFileName;
  final String? videoFileName;
  final String? note;
  final List<LessonEntity>? lessonIds;

  UpdateClassLessonParams({
    required this.id,
    this.exerciseFileName,
    this.videoFileName,
    this.note,
    this.lessonIds,
  });
}

class UpdateClassLessonUsecase implements Usecase<bool, UpdateClassLessonParams> {
  final LessonRepository lessonRepository;

  UpdateClassLessonUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateClassLessonParams param) {
    return lessonRepository.updateMyClass(
      lessonId: param.id,
      exerciseFileName: param.exerciseFileName,
      videoFileName: param.videoFileName,
      note: param.note,
      lessonIds: param.lessonIds,
    );
  }
}
