import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/blocs/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EnterEmailPage extends StatefulWidget {
  const EnterEmailPage({super.key, required this.onContinue});
  final void Function(BuildContext context, String emai) onContinue;

  @override
  State<EnterEmailPage> createState() => _EnterEmailPageState();
}

class _EnterEmailPageState extends State<EnterEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCon = TextEditingController();
  final _emailNode = FocusNode();
  late final AuthBloc _authBloc;

  @override
  void initState() {
    _authBloc = sl<AuthBloc>();
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _emailCon.dispose();
    _emailNode.dispose();
    super.dispose();
  }

  // Unfocus
  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: _onListenToTheEventWhenSendOtp,
        child: UnfocusWidget(
          child: BackgroundAuth(
            appBar: CustomAuthAppbar(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Quên mật khẩu',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                SizedBox(
                  height: 40.h,
                ),
                Text(
                  'Nhập email để nhận mã OTP',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 16.h,
                ),
                EnterEmailForm(
                  formKey: _formKey,
                  emailNode: _emailNode,
                  emailCon: _emailCon,
                  onEnterEmail: () {
                    if (_formKey.currentState?.validate() == true) {
                      _unFocus(context);
                      _authBloc.add(
                        SendOtp(email: _emailCon.text.trim()),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenSendOtp(BuildContext context, AuthState state) {
    if (state.isLoading) {
      showAppLoading(
        context,
        riveAnimationPath: 'assets/rive_animations/multi_loading_state.riv',
        onInit: sl<MultiLoadingStateService>().init,
      );
    } else if (state.failure != null) {
      sl<MultiLoadingStateService>().fireError();
      Future.delayed(Duration(seconds: 2), () {
        if (context.mounted) {
          context.pop();
          showAppDialog(
            context,
            title: 'Thông báo',
            content: 'Email không tồn tại trong hệ thống',
            type: DialogType.ok,
            confirmText: 'Đồng ý',
          );
        }
      });
    } else if (state.isSendOtpSuccess) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(Duration(seconds: 2), () {
        if (context.mounted) {
          context.pop();
          if (mounted) {
            final email = _emailCon.text.trim();
            widget.onContinue(context, email);
          }
        }
      });
    }
  }
}
