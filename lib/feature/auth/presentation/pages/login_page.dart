import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../blocs/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _usernameCon = TextEditingController();
  final _passwordCon = TextEditingController();

  final _usernameNode = FocusNode();
  final _passwordNode = FocusNode();
  final _authBloc = sl<AuthBloc>();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _usernameCon.dispose();
    _passwordCon.dispose();
    _usernameNode.dispose();
    _passwordNode.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,
      child: BlocListener<AuthBloc,AuthState>(
        listener: _onListenToTheEventWhenLoggingIn,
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
                        'Đăng nhập',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      LoginForm(
                          formKey: _formKey,
                          usernameCon: _usernameCon,
                          usernameNode: _usernameNode,
                          passwordNode: _passwordNode,
                          passwordCon: _passwordCon,
                          onLogin: () {
                              if (_formKey.currentState?.validate() == true) {
                                _unFocus(context);
                                _authBloc.add(
                                  Login(email: _usernameCon.text.trim(), password: _passwordCon.text.trim()),
                                );
                              }

                          },
                          onForgotPass: () => _onForgot(context)),
                    ],
                  )
            ),
          ),
        ),
      ),
    );
  }

  // Forgot the pass
  void _onForgot(BuildContext context) {
    _unFocus(context);
    context.push(
      '/auth/forgot-pass',
      extra: {
        'onContinue': (BuildContext ctx, String email) {
          ctx.push(
            '/auth/enter-otp',
            extra: {
              'email': email,
              'onCompleted': (BuildContext ctx2, String email) {
                ctx2.go('/auth/update-password',
                  extra: {'email': email});
              },
            },
          );
        }
      },
    );
  }

  // Unfocus
  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();
  void _onListenToTheEventWhenLoggingIn(BuildContext context, AuthState state) {
    final service = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();

    if (state.isLoading) {
      // Hiển thị loading animation
      showAppLoading(
        context,
        riveAnimationPath: 'assets/rive_animations/multi_loading_state.riv',
        onInit: service.init,
      );
    }
    else if (state.failure != null) {
      service.fireError();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) {
          context.pop();
        }
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Email hoặc mật khẩu không chính xác',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    }
    else if (state.accessToken != null) {
      service.fireCheck();

      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) {
          context.pop();
        }
        context.replace('/');
      });
    }
  }
}
