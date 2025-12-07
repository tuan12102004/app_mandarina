part of 'lesson_bloc.dart';

@freezed
sealed class LessonState with _$LessonState {
  const factory LessonState({
    @Default(false) bool isLoading,
    @Default(false) bool isDashboardLoading,
    @Default(false) bool updateClassSuccess,
    @Default(false) bool updateClassStatusSuccess,
    @Default(false) bool saveAttendanceSuccess,
    Failure? failure,
    LessonSessionEntity? lessonSessionEntity,
    DashboardPendingEntity? dashboardPendingEntity,
    @Default([]) List<AttendanceStudentEntity> student,
  }) = _LessonState;
}

