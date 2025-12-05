part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({
    required String email,
    required String password,
  }) = Login;

  const factory AuthEvent.sendOtp({
    required String email,
  }) = SendOtp;

  const factory AuthEvent.resendOtp({
    required String email,
  }) = ResendOtp;

  const factory AuthEvent.verifyOtp({
    required String email,
    required String otp,
  }) = VerifyOtp;

  const factory AuthEvent.forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  }) = ForgotPass;
}
