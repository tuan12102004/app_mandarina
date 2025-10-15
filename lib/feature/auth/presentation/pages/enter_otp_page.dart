import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EnterOtpPage extends StatefulWidget {
  final String email;
  final void Function()? onError;
  const EnterOtpPage({
    super.key,
    required this.email,
    this.onError,
  });

  @override
  State<EnterOtpPage> createState() => _EnterOtpPageState();
}

class _EnterOtpPageState extends State<EnterOtpPage> {
  late final CountDownBloc _countDownBloc;
  final _otpCodeCon = TextEditingController();
  final _otpCodeNode = FocusNode();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _countDownBloc = CountDownBloc();
    _countDownBloc.add(const CountDownEvent.startCountdown(second: 60));

    // Yêu cầu focus khi trang được xây dựng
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
    if (otpCode.trim() != "111111") {
      setState(() {
        _errorText = 'Mã không đúng';
        _otpCodeCon.clear();
      });
      widget.onError?.call();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _otpCodeNode.requestFocus();
      });
    } else {
      if (context.mounted) {
        context.go(
          '/auth/login',
        );
      }
    }
  }

  void _onResendOtp(context) {
    setState(() {
      _errorText = null;
    });
    _countDownBloc.add(const CountDownEvent.startCountdown(second: 60));
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: BackgroundAuth(
        appBar: CustomAuthAppbar(),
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
                              TextSpan(
                                text: 'Thời gian gửi còn lại ',
                              ),
                              TextSpan(
                                text: time,
                              ),
                            ]),
                      );
                    } else {
                      return Column(
                        children: [
                          Text(
                            "Mã đã hết hạn",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(color: Texts.textsBrand),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          CustomAdaptiveButton(
                            width: double.infinity,
                            onPressed: () => _onResendOtp(context),
                            text: 'Gửi lại',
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
    );
  }
}
