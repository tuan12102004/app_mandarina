import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/shared/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InputWithLabel extends StatelessWidget {
  final String label;
  final FocusNode _inputNode;
  final TextEditingController _inputCon;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final Widget? suffixIcon;
  final TextInputAction? textInputAction;
  const InputWithLabel(
      {super.key,
      required this.label,
      required FocusNode focusNode,
      required TextEditingController controller,
      this.hintText,
      this.readOnly = false,
      this.keyboardType,
      this.suffixIcon,
      this.textInputAction})
      : _inputNode = focusNode,
        _inputCon = controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.h,
      children: [
        SectionHeader(title: label),
        CustomInputField(
            focusNode: _inputNode,
            controller: _inputCon,
            hintText: hintText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            suffixIcon: suffixIcon,
            readOnly: readOnly!),
      ],
    );
  }
}
