import 'dart:io';

import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/usecase/change_email_usecase.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/usecase/change_password_usecase.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/usecase/update_profile_usecase.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/usecase/verify_change_email_otp_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/usecase/get_profile_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUsecase getProfileUsecase;
  final ChangeEmailUsecase changeEmailUsecase;
  final ChangePasswordUsecase changePasswordUsecase;
  final UpdateProfileUsecase updateProfileUsecase;
  final VerifyChangeEmailOtpUsecase verifyChangeEmailOtpUsecase;

  ProfileBloc({
    required this.getProfileUsecase,
    required this.changeEmailUsecase,
    required this.changePasswordUsecase,
    required this.updateProfileUsecase,
    required this.verifyChangeEmailOtpUsecase,
  }) : super(const ProfileState()) {
    on<GetProfile>(_onGetProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<ChangeEmail>(_onChangeEmail);
    on<VerifyChangeEmailOtp>(_onVerifyOtp);
    on<ChangePassword>(_onChangePassword);
  }

  // ========== GET PROFILE ==========
  void _onGetProfile(GetProfile event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getProfileUsecase(NoParam());

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (profile) => emit(state.copyWith(isLoading: false, profile: profile)),
    );
  }

  // ========== UPDATE PROFILE ==========
  void _onUpdateProfile(UpdateProfile event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, updateSuccess: false));

    final result = await updateProfileUsecase(
      UpdateProfileParams(
        avatar: event.avatar,
        fullname: event.fullname,
        phone: event.phone,
        education: event.education,
        experience: event.experience,
      ),
    );

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (_) => emit(state.copyWith(isLoading: false, updateSuccess: true)),
    );
  }

  // ========== CHANGE EMAIL ==========
  void _onChangeEmail(ChangeEmail event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, changeEmailSuccess: false));

    final result = await changeEmailUsecase(event.email);

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (_) => emit(state.copyWith(isLoading: false, changeEmailSuccess: true)),
    );
  }

  // ========== VERIFY OTP ==========
  void _onVerifyOtp(VerifyChangeEmailOtp event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, verifyOtpSuccess: false));

    final result = await verifyChangeEmailOtpUsecase(
      VerifyChangeEmailOtpParams(email: event.email, otp: event.otp),
    );

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (_) => emit(state.copyWith(isLoading: false, verifyOtpSuccess: true)),
    );
  }

  // ========== CHANGE PASSWORD ==========
  void _onChangePassword(ChangePassword event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, changePasswordSuccess: false));

    final result = await changePasswordUsecase(
      ChangePasswordParams(
        oldPassword: event.oldPassword,
        newPassword: event.newPassword,
        passwordConfirm: event.passwordConfirm,
      ),
    );

    result.fold(
          (f) => emit(state.copyWith(isLoading: false, failure: f)),
          (_) => emit(state.copyWith(isLoading: false, changePasswordSuccess: true)),
    );
  }
}
