part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(false) bool isLoading,
    ProfileEntity? profile,
    Failure? failure,
    @Default(false) bool updateSuccess,
    @Default(false) bool changeEmailSuccess,
    @Default(false) bool verifyOtpSuccess,
    @Default(false) bool changePasswordSuccess,
}) = _ProfileState;
}
