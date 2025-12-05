import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../entities/course_lesson_entity.dart';
import '../repos/course_lessons_repository.dart';

class UpdateCourseLessonParams {
  final int id;
  final String title;
  final List<HanziEntity> vocabularyIds;

  UpdateCourseLessonParams(
      {required this.id, required this.title, required this.vocabularyIds});
}

class UpdateCourseLessonUsecase
    implements Usecase<bool, UpdateCourseLessonParams> {
  final CourseLessonsRepository courseLessonsRepository;

  UpdateCourseLessonUsecase({required this.courseLessonsRepository});

  @override
  Future<Either<Failure, bool>> call(
      UpdateCourseLessonParams param) async {
    return await courseLessonsRepository.updateCourseLesson(
        id: param.id, title: param.title, vocabularyIds: param.vocabularyIds);
  }
}
