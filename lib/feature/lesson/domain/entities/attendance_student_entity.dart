import '../../data/models/attendance_student_model/attendance_student_model.dart';

class AttendanceStudentEntity {
  final int id;
  final String fullname;
  bool isChecked;
  AttendanceStudentEntity({
    required this.id,
    required this.fullname,
    this.isChecked = false,
  });

  String get status => isChecked ? "present" : "not_start";

  AttendanceStudentModel get toModel => AttendanceStudentModel(
    id: id,
    fullname: fullname,
    isChecked: isChecked,
    status: status,
  );
}
