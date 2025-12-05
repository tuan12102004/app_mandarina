import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameCon;
  final FocusNode usernameNode;
  final FocusNode passwordNode;
  final TextEditingController passwordCon;
  final VoidCallback onLogin;
  final VoidCallback onForgotPass;

  const LoginForm({
    super.key,
    required this.formKey,
    required this.usernameCon,
    required this.usernameNode,
    required this.passwordNode,
    required this.passwordCon,
    required this.onLogin,
    required this.onForgotPass,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomInputField(
            fieldStyle: InputFieldStyle.underline,
            hintText: "Email",
            suffixIcon: Icon(
              Icons.edit,
              color: Texts.textsSecondary.withValues(alpha: .5),
              size: 22.sp,
            ),
            controller: usernameCon,
            focusNode: usernameNode,
            textInputAction: TextInputAction.done,
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(passwordNode),
            keyboardType: TextInputType.emailAddress,
            validator: InputValidators.validateEmail,
          ),
          SizedBox(height: 16.h),
          CustomPassField(
            hintText: "Mật khẩu",
            controller: passwordCon,
            focusNode: passwordNode,
            validator: InputValidators.validatePassword,
            textInputAction: TextInputAction.done,
            onEditingComplete: onLogin,
          ),
          SizedBox(height: 40.h),
          CustomAdaptiveTapEffect(
              onPressed: onForgotPass,
              text: "Quên mật khẩu",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(color: Texts.textsBrand)),
          SizedBox(height: 16.h),
          CustomAdaptiveButton(
            width: double.infinity,
            onPressed: onLogin,
            text: 'Đăng nhập',
          ),
        ],
      ),
    );
  }
}
