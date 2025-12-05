import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../entities/course_lesson_entity.dart';
import '../repos/course_lessons_repository.dart';

class GetDetailCourseLessonUsecase implements Usecase<CourseLessonEntity,int>{
  final CourseLessonsRepository courseLessonsRepository;
  GetDetailCourseLessonUsecase({required this.courseLessonsRepository});

  @override
  Future<Either<Failure, CourseLessonEntity>> call(int id) async {
    return await courseLessonsRepository.getDetailCourseLesson(id: id);
  }
}