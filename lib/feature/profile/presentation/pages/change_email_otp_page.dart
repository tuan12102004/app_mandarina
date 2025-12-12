import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ChangeEmailOtpPage extends StatefulWidget {
  final String email;
  final Function(String)? onEmailChanged;

  const ChangeEmailOtpPage({
    super.key,
    required this.email,
    required this.onEmailChanged,
  });

  @override
  State<ChangeEmailOtpPage> createState() => _ChangeEmailOtpPageState();
}

class _ChangeEmailOtpPageState extends State<ChangeEmailOtpPage> {
  late final CountDownBloc _countDownBloc;
  final _otpCodeCon = TextEditingController();
  final _otpCodeNode = FocusNode();
  String? _errorText;

  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _countDownBloc = CountDownBloc();
    _countDownBloc.add(const CountDownEvent.startCountdown(second: 60));
    _profileBloc = sl<ProfileBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_otpCodeNode);
    });
  }

  @override
  void dispose() {
    _countDownBloc.close();
    _otpCodeCon.dispose();
    _otpCodeNode.dispose();
    super.dispose();
  }

  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();

  void _onEnterOtp(String otpCode) {
    _unFocus(context);
    final code = otpCode.trim().toString();
    final email = widget.email.trim();
    print('DEBUG: email = ${widget.email}');
    print('DEBUG: OTP entered = $code');
    _profileBloc.add(ProfileEvent.verifyChangeEmailOtp(email: email, otp: code));
  }

  void _onResendOtp(BuildContext context) {
    setState(() {
      _errorText = null;
    });
    _profileBloc.add(ProfileEvent.changeEmail(email:  widget.email.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _profileBloc,
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: _onListenToTheEventWhenVerifyOtp,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(),
            body: Padding(
              padding: EdgeInsets.symmetric(vertical: 32.h,horizontal: 16.w),
              child: Column(
                children: [
                  Text(
                    'Nhập mã xác nhận',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 40.h),
                  Text(
                    'Nhập mã OTP đã gửi qua email \n${formatHiddenEmail(widget.email)}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 24.h),
                  EnterOtpForm(
                    controller: _otpCodeCon,
                    focusNode: _otpCodeNode,
                    errorText: _errorText,
                    onCompleted: (otpCode) => _onEnterOtp(otpCode),
                  ),
                  SizedBox(height: 16.h),
                  BlocBuilder<CountDownBloc, CountDownState>(
                    bloc: _countDownBloc,
                    builder: (context, state) {
                      return state.maybeWhen(
                        remainingTime: (time, isActive) {
                          if (isActive) {
                            return RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(color: Texts.textsBrand),
                                children: [
                                  const TextSpan(text: 'Thời gian gửi còn lại '),
                                  TextSpan(text: time),
                                ],
                              ),
                            );
                          } else {
                            // HẾT HẠN OTP → HIỂN THỊ "Gửi mã lại"
                            return Column(
                              children: [
                                Text(
                                  "Mã đã hết hạn",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(color: Texts.textsBrand),
                                ),
                                SizedBox(height: 16.h),
                                CustomAdaptiveButton(
                                  width: 361,
                                  onPressed: () => _onResendOtp(context),
                                  text: 'Gửi mã lại',
                                ),
                              ],
                            );
                          }
                        },
                        orElse: () => const SizedBox.shrink(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenVerifyOtp(BuildContext context, ProfileState state) {
    if (state.isLoading) {
      _unFocus(context);
      showAppLoading(
        context,
        riveAnimationPath: 'assets/rive_animations/multi_loading_state.riv',
        onInit: sl<MultiLoadingStateService>().init,
      );
    }else if (state.failure != null) {
      sl<MultiLoadingStateService>().fireError();

      // Delay 200ms trước khi setState
      Future.delayed(const Duration(milliseconds: 200), () {
        if (!mounted) return;

        setState(() {
          _errorText = 'Mã không đúng';
          _otpCodeCon.clear();
        });
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) context.pop();
        });
      });
    }
    else if (state.verifyOtpSuccess) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          context.pop();
        }
        widget.onEmailChanged?.call(widget.email);
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Đổi email thành công.',
          type: DialogType.ok,
          confirmText: 'Xác nhận',
          onConfirm: () {
            if (context.mounted) {
              context.pop();
            }
            context.pop(true);
          },
        );
      });
    }
    else if (state.changeEmailSuccess) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          context.pop();
        }
      });
      if (!_countDownBloc.isClosed) {
        _countDownBloc.add(const CountDownEvent.startCountdown(second: 60));
      }
    }
  }
}
