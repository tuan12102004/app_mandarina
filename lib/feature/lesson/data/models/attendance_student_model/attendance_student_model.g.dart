// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceStudentModel _$AttendanceStudentModelFromJson(
        Map<String, dynamic> json) =>
    _AttendanceStudentModel(
      id: (json['id'] as num?)?.toInt(),
      fullname: json['fullname'] as String?,
      isChecked: json['isChecked'] as bool? ?? false,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$AttendanceStudentModelToJson(
        _AttendanceStudentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullname': instance.fullname,
      'isChecked': instance.isChecked,
      'status': instance.status,
    };
