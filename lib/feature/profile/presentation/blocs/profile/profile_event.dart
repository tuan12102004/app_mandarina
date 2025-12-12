part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfile() = GetProfile;
  const factory ProfileEvent.updateProfile({
    File? avatar,
    String? oldAvatar,
    String? fullname,
    String? phone,
    String? education,
    String? experience,
  }) = UpdateProfile;

  const factory ProfileEvent.changeEmail({
    required String email,
  }) = ChangeEmail;

  const factory ProfileEvent.verifyChangeEmailOtp({
    required String email,
    required String otp,
  }) = VerifyChangeEmailOtp;

  const factory ProfileEvent.changePassword({
    required String oldPassword,
    required String newPassword,
    required String passwordConfirm,
  }) = ChangePassword;
}
