part of 'setting_bloc.dart';

@freezed
sealed class SettingState with _$SettingState {
  const factory SettingState({
    @Default(false) bool isLoading,
    Failure? failure,

    // Value
    String? instagram,
    String? information,
    String? siteLogo,
    String? zalo,
    String? hotline,
    String? address,
    String? email,
    String? facebook,

    // Name / Title
    String? instagramName,
    String? zaloName,
    String? hotlineName,
    String? emailName,
    String? facebookName,
    String? addressName,
  }) = _SettingState;
}
