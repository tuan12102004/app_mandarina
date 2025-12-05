import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/lesson_repository.dart';

class SaveStudentAttendanceParams {
  final int id;
  final List<AttendanceStudentEntity> students;
  SaveStudentAttendanceParams({required this.id, required this.students});
}
class SaveStudentAttendanceUsecase implements Usecase<bool, SaveStudentAttendanceParams>{
  final LessonRepository lessonRepository;
  SaveStudentAttendanceUsecase({required this.lessonRepository});
  @override
  Future<Either<Failure, bool>> call(SaveStudentAttendanceParams param) async {
    return await lessonRepository.saveAttendance(id: param.id, students: param.students);
  }
}