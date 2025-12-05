import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/shared_prefs_service.dart';
import '../../domain/usecase/forgot_pass_usecase.dart';
import '../../domain/usecase/login_usecase.dart';
import '../../domain/usecase/resend_otp_usecase.dart';
import '../../domain/usecase/send_otp_usecase.dart';
import '../../domain/usecase/verify_otp_usecase.dart';

part 'auth_event.dart';

part 'auth_state.dart';

part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final SendOtpUsecase sendOtpUsecase;
  final ResendOtpUsecase reSendOtpUsecase;
  final VerifyOtpUsecase verifyOtpUsecase;
  final ForgotPassUsecase forgotPassUsecase;

  AuthBloc({
    required this.loginUsecase,
    required this.sendOtpUsecase,
    required this.reSendOtpUsecase,
    required this.verifyOtpUsecase,
    required this.forgotPassUsecase,
  }) : super(const AuthState()) {
    on<Login>(_onLogin);
    on<SendOtp>(_onSendOtp);
    on<ResendOtp>(_onResendOtp);
    on<VerifyOtp>(_onVerifyOtp);
    on<ForgotPass>(_onForgotPass);
  }

  void _onLogin(Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await loginUsecase(
      LoginParams(email: event.email, password: event.password),
    );

    await result.fold(
          (failure) async {
        emit(state.copyWith(isLoading: false, failure: failure));
      },
          (login) async {
        await sl<SharedPrefsService>().saveString(
          SharedPrefsKey.accessToken,
          login.accessToken,
        );
        emit(state.copyWith(
          isLoading: false,
          accessToken: login.accessToken,
          failure: null,
        ));
      },
    );
  }

  void _onResendOtp(ResendOtp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true ,failure: null, resultVerifyOtp: false));
    final result = await reSendOtpUsecase.call(event.email);
    result.fold(
        (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
        (_) => emit(
            state.copyWith(isLoading: false, failure: null, isReSendOtpSuccess: true)));
  }
  void _onSendOtp(SendOtp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await sendOtpUsecase.call(event.email);
    result.fold(
            (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
            (_) => emit(
            state.copyWith(isLoading: false, isSendOtpSuccess: true, failure: null)));
  }

  void _onVerifyOtp(VerifyOtp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await verifyOtpUsecase
        .call(VerifyOtpParams(email: event.email, otp: event.otp));

    result.fold(
          (failure) {
        emit(state.copyWith(isLoading: false, failure: failure));
      },
          (_) => emit(
        state.copyWith(isLoading: false, resultVerifyOtp: true,failure: null),
      ),
    );
  }


  void _onForgotPass(ForgotPass event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));
    final result = await forgotPassUsecase.call(ForgotPassParams(
        email: event.email,
        password: event.password,
        passwordConfirm: event.passwordConfirm));
    result.fold(
        (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
        (_) =>
            emit(state.copyWith(isLoading: false, resultForgotPass: true, failure: null)));
  }
}
