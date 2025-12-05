import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnterEmailForm extends StatelessWidget {
  final GlobalKey<FormState> _formKey;
  final FocusNode _emailNode;
  final TextEditingController _emailCon;
  final VoidCallback onEnterEmail;

  const EnterEmailForm({
    super.key,
    required GlobalKey<FormState> formKey,
    required FocusNode emailNode,
    required TextEditingController emailCon,
    required this.onEnterEmail,
  })  : _formKey = formKey,
        _emailNode = emailNode,
        _emailCon = emailCon;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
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
              focusNode: _emailNode,
              controller: _emailCon,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              onEditingComplete: onEnterEmail,
              validator: (value) => InputValidators.validateEmail(value)),
          SizedBox(height: 40.h),
          CustomAdaptiveButton(
            width: double.infinity,
            onPressed: onEnterEmail,
            text: 'Gửi mã',
          ),
        ],
      ),
    );
  }
}
