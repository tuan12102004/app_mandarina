import 'package:app_madarin_3081_staff/feature/course_lessons/domain/entities/course_lesson_entity.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/lesson_repository.dart';

class UpdateClassLessonParams {
  final int id;
  final String? exerciseFileName;
  final String? videoFileName;
  final String? note;
  final List<CourseLessonEntity>? lessonIds;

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
