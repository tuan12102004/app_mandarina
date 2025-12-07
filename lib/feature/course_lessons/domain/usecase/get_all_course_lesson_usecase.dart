import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../entities/course_lesson_entity.dart';
import '../repos/course_lessons_repository.dart';

class GetAllCourseLessonUsecase implements Usecase<List<CourseLessonEntity>,PaginatorParam<NoParam>>{
  final CourseLessonsRepository courseLessonsRepository;
  GetAllCourseLessonUsecase({required this.courseLessonsRepository});

  @override
  Future<Either<Failure, List<CourseLessonEntity>>> call(PaginatorParam<NoParam> param) async {
    return await courseLessonsRepository.getAllCourseLesson(
      limit: param.limit,
      page: param.page,
    );
  }
}