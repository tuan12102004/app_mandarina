import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/classroom_entity.dart';
import '../schedule_model/schedule_model.dart';

part 'classroom_model.freezed.dart';
part 'classroom_model.g.dart';

@freezed
sealed class ClassroomModel with _$ClassroomModel {
  const factory ClassroomModel({
    int? id,
    String? code,
    String? name,
    String? level,
    @JsonKey(name: 'link_meet') String? linkMeet,
    @JsonKey(name: 'image') String? imageUrl,
    String? status,
    @JsonKey(name: 'max_students') String? maxStudents,
    List<ScheduleModel>? schedule,
  }) = _ClassroomModel;

  factory ClassroomModel.fromJson(Map<String, dynamic> json) =>
      _$ClassroomModelFromJson(json);
}

extension ClassroomModelX on ClassroomModel {
  ClassroomEntity get toEntity {
    return ClassroomEntity(
      id: id,
      code: code,
      name: name,
      level: level,
      linkMeet: linkMeet,
      status: status,
      imageUrl: imageUrl,
      maxStudents: maxStudents,
      schedule: schedule?.map((e) => e.toEntity).toList(),
    );
  }
}
