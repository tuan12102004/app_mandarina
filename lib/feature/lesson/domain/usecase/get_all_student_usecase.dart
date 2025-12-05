import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/lesson_repository.dart';

class GetAllStudentParams {
  final int id;
  final String? search;
  final String? status;

  GetAllStudentParams({required this.search,required this.status,required this.id,});
}
class GetAllStudentUsecase implements Usecase<List<AttendanceStudentEntity>,GetAllStudentParams>{
  final LessonRepository lessonRepository;
  GetAllStudentUsecase({required this.lessonRepository});

  @override
  Future<Either<Failure, List<AttendanceStudentEntity>>> call(GetAllStudentParams param) async {
    return await lessonRepository.getAllStudent(
      id: param.id,
      status: param.status,
      search: param.search,
    );
  }
}