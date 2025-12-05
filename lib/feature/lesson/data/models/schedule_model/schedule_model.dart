import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/schedule_entity.dart';

part 'schedule_model.freezed.dart';
part 'schedule_model.g.dart';

@freezed
sealed class ScheduleModel with _$ScheduleModel {
  const factory ScheduleModel({
    int? value,
    String? name,
  }) = _ScheduleModel;

  factory ScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleModelFromJson(json);
}

extension ScheduleModelX on ScheduleModel {
  ScheduleEntity get toEntity => ScheduleEntity(
    value: value,
    name: name,
  );
}
