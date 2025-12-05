import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/attendance_student_entity.dart';

part 'attendance_student_model.freezed.dart';
part 'attendance_student_model.g.dart';

@freezed
sealed class AttendanceStudentModel with _$AttendanceStudentModel {
  const factory AttendanceStudentModel({
    int? id,
    String? fullname,
    @JsonKey(defaultValue: false) bool? isChecked,
    String? status,
  }) = _AttendanceStudentModel;

  factory AttendanceStudentModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceStudentModelFromJson(json);
}
extension AttendanceStudentModelX on AttendanceStudentModel {
  AttendanceStudentEntity get toEntity => AttendanceStudentEntity(
      id: id ?? 0,
      fullname: fullname ?? '',
      isChecked: status == 'present'
  );
}