import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/course_lessons_repository.dart';

class AddNewCourseLessonParams {
  final String title;
  final List<HanziEntity> vocabularyIds;

  AddNewCourseLessonParams({required this.title, required this.vocabularyIds});
}

class AddNewCourseLessonUsecase
    implements Usecase<bool, AddNewCourseLessonParams> {
  final CourseLessonsRepository courseLessonsRepository;

  AddNewCourseLessonUsecase({required this.courseLessonsRepository});

  @override
  Future<Either<Failure, bool>> call(
      AddNewCourseLessonParams param) async {
    return await courseLessonsRepository.addNewCourseLesson(
        title: param.title, vocabularyIds: param.vocabularyIds);
  }
}
