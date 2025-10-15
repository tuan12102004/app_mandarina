import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnterOtpForm extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String? errorText;
  final ValueChanged<String> onCompleted;

  const EnterOtpForm({
    super.key,
    required this.controller,
    required this.focusNode,
    this.errorText,
    required this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomOtpcodeField(
          controller: controller,
          focusNode: focusNode,
          onCompleted: onCompleted,
        ),
        SizedBox(
          height: 40.h,
        ),
        Visibility(
          visible: errorText != null,
          child: Text(
            errorText ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge!
                .copyWith(color: Texts.textsBrand, fontWeight: FontWeight.w600),
          ),
        )
      ],
    );
  }
}
