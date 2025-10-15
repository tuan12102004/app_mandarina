import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _usernameCon.dispose();
    _passwordCon.dispose();
    _usernameNode.dispose();
    _passwordNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double deviceHeight = MediaQuery.of(context).size.height;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },
      child: UnfocusWidget(
        child: BackgroundAuth(
          appBar: null,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: deviceHeight <= 670
                    ? const AlwaysScrollableScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(bottom: 16.h),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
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
                            onLogin: () => _onLogin(context),
                            onForgotPass: () => _onForgot(context)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Forgot the pass
  void _onForgot(BuildContext context) {
    _unFocus(context);
    context.push('/auth/forgot-pass');
  }

  // Unfocus
  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();

  // // Login
  void _onLogin(BuildContext context) {
    if (_formKey.currentState?.validate() == true) {
      _unFocus(context);
      const String correctEmail = "test@gmail.com";
      const String correctPassword = "123456";

      final String enteredEmail = _usernameCon.text.trim();
      final String enteredPassword = _passwordCon.text.trim();

      if (enteredEmail == correctEmail && enteredPassword == correctPassword) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return const Center(child: CircularProgressIndicator());
          },
        );

        Future.delayed(const Duration(seconds: 1), () {
          if (context.mounted) {
            Navigator.of(context).pop();
            context.go('/');
          }
        });
      } else {
        showAppDialog(
          context,
          title: "Thông báo",
          content: "Sai email hoặc mật khẩu",
          type: DialogType.ok,
        );
      }
    }
  }
}
