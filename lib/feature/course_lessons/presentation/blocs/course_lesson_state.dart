part of 'course_lesson_bloc.dart';

@freezed
sealed class CourseLessonState with _$CourseLessonState {
  const factory CourseLessonState({
    @Default(false) bool isLoading,
    CourseLessonEntity? detailCourseLesson,
    Failure? failure,
    @Default(false) bool success,
  }) = _CourseLessonState;
}
