import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/setting_entity.dart';

part 'setting_model.freezed.dart';
part 'setting_model.g.dart';

@freezed
sealed class SettingModel with _$SettingModel {
  const factory SettingModel({
    @JsonKey(name: 'setting_key') String? settingKey,
    @JsonKey(name: 'setting_name') String? settingName,
    @JsonKey(name: 'plain_value') String? plainValue,
  }) = _SettingModel;

  factory SettingModel.fromJson(Map<String, dynamic> json) =>
      _$SettingModelFromJson(json);
}

extension SettingModelX on SettingModel {
  SettingEntity get toEntity {
    return SettingEntity(
      settingKey: settingKey,
      settingName: settingName,
      plainValue: plainValue,
    );
  }
}
