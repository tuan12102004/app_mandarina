import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/blocs/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../widgets/forgot_pass/enter_forgot_pass_form.dart';

class EnterForgotPassPage extends StatefulWidget {
  const EnterForgotPassPage({super.key, required this.email});
  final String email;
  @override
  State<EnterForgotPassPage> createState() => _EnterForgotPassPageState();
}

class _EnterForgotPassPageState extends State<EnterForgotPassPage> {
  final _formKey = GlobalKey<FormState>();

  final _passwordCon = TextEditingController();
  final _confirmPassCon = TextEditingController();

  final _passwordNode = FocusNode();
  final _confirmPassNote = FocusNode();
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
    _confirmPassCon.dispose();
    _passwordCon.dispose();
    _confirmPassNote.dispose();
    _passwordNode.dispose();
    super.dispose();
  }

  void onLogin() {
    if (_formKey.currentState?.validate() == false) return;
    if (_formKey.currentState?.validate() == true) {
      _authBloc.add(ForgotPass(
          email: widget.email,
          password: _passwordCon.text.trim(),
          passwordConfirm: _confirmPassCon.text.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,
      child: BlocListener<AuthBloc,AuthState>(
        listener: _onListenToTheEventWhenUpdatePassword,
        child: PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if (!didPop) {
              SystemNavigator.pop();
            }
          },
          child: UnfocusWidget(
            child: BackgroundAuth(
              appBar: null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 40.h,
                children: [
                  Text(
                    'Cập nhật mật khẩu',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  EnterForgotPassForm(
                    formKey: _formKey,
                    passwordCon: _passwordCon,
                    confirmPasswordCon: _confirmPassCon,
                    passwordNode: _passwordNode,
                    confirmPasswordConNode: _confirmPassNote,
                  ),
                  CustomAdaptiveButton(
                    width: double.infinity,
                    onPressed: onLogin,
                    text: 'Cập nhật mật khẩu',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  void _onListenToTheEventWhenUpdatePassword(BuildContext context, AuthState state) {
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
          showAppSnackbar(
            context,
            content: state.failure!.err,
            snackbarType: SnackbarType.error,
          );
        }
      });
    } else if (state.resultForgotPass) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(Duration(seconds: 2), () {
        if (context.mounted) {
          context.pop();
          showAppDialog(
            context,
            title: 'Thông báo',
            content: 'Cập nhật mật khẩu thành công',
            type: DialogType.ok,
            confirmText: 'Đồng ý',
            onConfirm: () {
              context.go('/auth/login');
            },
          );
        }
      });
    }
  }
}
