import 'package:app_madarin_3081_staff/feature/profile/domain/usecase/get_setting_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/usecase/usecase.dart';

part 'setting_event.dart';
part 'setting_state.dart';
part 'setting_bloc.freezed.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final GetSettingUsecase getSettingUsecase;

  SettingBloc({required this.getSettingUsecase})
      : super(const SettingState()) {
    on<GetSetting>(_onGetSetting);
  }

  Future<void> _onGetSetting(GetSetting event, Emitter<SettingState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getSettingUsecase(NoParam());

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (settings) {
        // Lấy value
        String? getValue(String key) {
          try {
            final item = settings.firstWhere(
                  (s) => s.settingKey != null && s.settingKey!.contains(key),
            );
            return item.plainValue;
          } catch (_) {
            return null;
          }
        }

        // Lấy title / name
        String? getName(String key) {
          try {
            final item = settings.firstWhere(
                  (s) => s.settingKey != null && s.settingKey!.contains(key),
            );
            // Loại bỏ dấu ':' ở cuối nếu có
            final name = item.settingName;
            if (name != null && name.endsWith(':')) {
              return name.substring(0, name.length - 1);
            }
            return name;
          } catch (_) {
            return null;
          }
        }

        emit(state.copyWith(
          isLoading: false,

          // Values
          email: getValue('email'),
          zalo: getValue('zalo'),
          hotline: getValue('hotline'),
          facebook: getValue('facebook'),
          instagram: getValue('instagram'),
          information: getValue('information'),
          siteLogo: getValue('site_logo'),
          address: getValue('address'),

          // Names / Titles
          emailName: getName('email'),
          addressName: getName('address'),
          zaloName: getName('zalo'),
          hotlineName: getName('hotline'),
          facebookName: getName('facebook'),
          instagramName: getName('instagram'),
        ));
      },
    );
  }
}

