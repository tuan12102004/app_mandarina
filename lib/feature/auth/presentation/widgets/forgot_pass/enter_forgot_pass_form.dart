import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnterForgotPassForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController passwordCon;
  final FocusNode passwordNode;
  final TextEditingController confirmPasswordCon;
  final FocusNode confirmPasswordConNode;

  const EnterForgotPassForm({
    super.key,
    required this.formKey,
    required this.confirmPasswordCon,
    required this.confirmPasswordConNode,
    required this.passwordNode,
    required this.passwordCon,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 16.h,
        children: [
          CustomPassField(
            hintText: "Mật khẩu Mới",
            controller: passwordCon,
            focusNode: passwordNode,
            validator: InputValidators.validatePassword,
            textInputAction: TextInputAction.done,
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(confirmPasswordConNode),
          ),
          CustomPassField(
            hintText: "Nhập lại mật khẩu mới",
            controller: confirmPasswordCon,
            focusNode: confirmPasswordConNode,
            validator: (value) =>
                InputValidators.validateConfirmPassword(
                  passwordCon.text.trim(),
                  value,
                ),
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
