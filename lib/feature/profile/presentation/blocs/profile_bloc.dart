import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/usecase/get_profile_usecase.dart';

part 'profile_event.dart';

part 'profile_state.dart';

part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUsecase getProfileUsecase;

  ProfileBloc({required this.getProfileUsecase}) : super(const ProfileState()) {
    on<GetProfile>(_onGetProfile);
  }

  void _onGetProfile(GetProfile event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getProfileUsecase.call(NoParam());

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (profile) => emit(state.copyWith(isLoading: false, profile: profile)),
    );
  }
}
