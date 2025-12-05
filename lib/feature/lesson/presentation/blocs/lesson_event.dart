part of 'lesson_bloc.dart';

@freezed
class LessonEvent with _$LessonEvent {
  const factory LessonEvent.getTodayClass({required String date}) = GetTodayClass;
  const factory LessonEvent.getAllCompletedClass() = GetAllCompletedClass;
  const factory LessonEvent.getAllStudent({required String? status, required String? search,required int id}) = GetAllStudent;
  const factory LessonEvent.saveAttendance({
    required int classId,
    required List<AttendanceStudentEntity> students,
  }) = SaveAttendance;
  const factory LessonEvent.updateLesson({
    required int lessonId,
    String? exerciseFileName,
    String? videoFileName,
    String? note,
    List<LessonEntity>? lessonIds,
  }) = UpdateLesson;

  const factory LessonEvent.getDetailLesson({required int id}) = GetDetailLesson;
  const factory LessonEvent.getWeeklyClassroomStats() = GetWeeklyClassroomStats;
  const factory LessonEvent.updateClassStatus({required int lessonId, required String status}) = UpdateClassStatus;

}
