import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../entities/course_lesson_entity.dart';

abstract interface class CourseLessonsRepository {
  Future<Either<Failure,List<CourseLessonEntity>>> getAllCourseLesson({
    required int page,
    required int limit,
});
  Future<Either<Failure,bool>> addNewCourseLesson({
    required String title,
    required List<HanziEntity> vocabularyIds,
});
  Future<Either<Failure,bool>> updateCourseLesson({
    required int id,
    required String title,
    required List<HanziEntity> vocabularyIds,
  });
  Future<Either<Failure,CourseLessonEntity>> getDetailCourseLesson({required int id});
}