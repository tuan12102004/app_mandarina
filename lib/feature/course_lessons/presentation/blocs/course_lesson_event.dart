part of 'course_lesson_bloc.dart';

@freezed
class CourseLessonEvent with _$CourseLessonEvent {
  const factory CourseLessonEvent.getAllCourseLesson() = GetAllCourseLesson;
  const factory CourseLessonEvent.addNewCourseLesson({
    required String title,
    required List<HanziEntity> vocabularyIds,
  }) = AddNewCourseLesson;
  const factory CourseLessonEvent.updateCourseLesson({
    required int id,
    required String title,
    required List<HanziEntity> vocabularyIds,
  }) = UpdateCourseLesson;
  const factory CourseLessonEvent.getDetailCourseLesson({
    required int id,
  }) = GetDetailCourseLesson;
}
