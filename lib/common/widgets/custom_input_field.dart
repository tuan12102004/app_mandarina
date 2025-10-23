import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/config/theme/app_themes.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomInputField extends StatelessWidget {
  final String? hintText;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final void Function()? onEditingComplete;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefixIcon;
  final Color? fillColor;
  final TextAlign textAlign;
  final void Function(String)? onChanged;
  final Widget? counter;
  final String? counterText;
  final bool? enabled;
  final int? maxLength;
  final String? suffixText;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final VoidCallback? onTap;
  final InputFieldStyle fieldStyle;

  const CustomInputField({
    super.key,
    this.hintText,
    this.focusNode,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
    this.onEditingComplete,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.contentPadding,
    this.prefixIcon,
    this.fillColor,
    this.textAlign = TextAlign.start,
    this.onChanged,
    this.counter,
    this.counterText,
    this.enabled,
    this.maxLength,
    this.suffixText,
    this.style,
    this.hintStyle,
    this.onTap,
    this.fieldStyle = InputFieldStyle.outline,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      maxLines: maxLines,
      minLines: minLines,
      readOnly: readOnly,
      obscureText: obscureText,
      focusNode: focusNode,
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      textAlign: textAlign,
      style: style ?? Theme.of(context).textTheme.titleMedium,
      validator: validator,
      onTap: onTap,
      maxLength: maxLength,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      decoration: InputDecoration(
        counter: counter,
        counterText: counterText,
        counterStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Texts.textsTertiary.withValues(alpha: 0.1),
            ),
        hintText: hintText,
        hintStyle: hintStyle,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        fillColor: fillColor,
        suffixText: suffixText,
        border: AppTheme.inputFieldStyle(fieldStyle),
        enabledBorder: AppTheme.inputFieldStyle(fieldStyle,
            borderColor: InputFields.inputFieldsDefaultOutline),
        focusedBorder: AppTheme.inputFieldStyle(fieldStyle,
            borderColor: InputFields.inputFieldsFocusOutline),
        errorBorder: AppTheme.inputFieldStyle(fieldStyle,
            borderColor: InputFields.inputFieldsWrongOutline),
        focusedErrorBorder: AppTheme.inputFieldStyle(fieldStyle,
            borderColor: InputFields.inputFieldsCorrectOutline),
      ),
    );
  }
}
