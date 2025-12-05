part of 'auth_bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState({
    @Default(false) bool isLoading,
    @Default(false) bool isSendOtpSuccess,
    @Default(false) bool isReSendOtpSuccess,
    @Default(false) bool resultVerifyOtp,
    @Default(false) bool resultForgotPass,
    String? accessToken,
    Failure? failure,
  }) = _AuthState;
}
