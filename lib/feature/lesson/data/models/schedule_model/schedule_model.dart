import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/schedule_entity.dart';

part 'schedule_model.freezed.dart';
part 'schedule_model.g.dart';

@freezed
sealed class ScheduleModel with _$ScheduleModel {
  const factory ScheduleModel({
    int? id,
    int? weekDay,
    String? start,
    String? end,
  }) = _ScheduleModel;

  factory ScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleModelFromJson(json);
}

// Extension để convert sang ScheduleEntity
extension ScheduleModelX on ScheduleModel {
  ScheduleEntity get toEntity => ScheduleEntity(
    id: id,
    weekDay: weekDay,
    start: start,
    end: end,
  );
}
