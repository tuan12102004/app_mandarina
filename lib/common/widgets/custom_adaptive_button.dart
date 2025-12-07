import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAdaptiveButton extends StatelessWidget {
  final double? width;
  final double? height;
  final VoidCallback? onPressed;
  final String? text;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  final Color borderColor;
  final double? borderWidth;
  final Icon? preffixWidget;
  final Widget? suffixWidget;
  final AlignmentGeometry? alignment;
  final double? fontSize;
  final bool? isOpacity;
  final FontWeight? fontWeight;
  final TextStyle? style;
  final List<BoxShadow>? boxShadow;
  final bool? spaceBetween;
  final double? spacing;

  const CustomAdaptiveButton({
    super.key,
    this.width,
    this.height,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.radius,
    this.borderColor = AppColors.transparent,
    this.borderWidth,
    this.preffixWidget,
    this.suffixWidget,
    this.alignment,
    this.fontSize,
    this.isOpacity,
    this.fontWeight,
    this.boxShadow,
    this.spaceBetween = false,
    this.style,
    this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    Widget buildContent(BuildContext context) {
      final textWidget = Text(
        text ?? '',
        style: style ??
            Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: textColor ?? Buttons.buttonsPrimaryLabel,
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                ),
      );

      if (spaceBetween!) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: spacing ?? 3.w,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (preffixWidget != null) ...[
                  preffixWidget!,
                ],
                textWidget,
              ],
            ),
            if (suffixWidget != null) suffixWidget!,
          ],
        );
      } else {
        return Row(
          spacing: spacing ?? 3.w,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (preffixWidget != null) ...[
              preffixWidget!,
            ],
            textWidget,
            if (suffixWidget != null) ...[
              suffixWidget!,
            ],
          ],
        );
      }
    }

    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    // If current platform is iOS
    if (isIOS) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? 12.r),
            border: Border.all(width: borderWidth ?? 1.w, color: borderColor),
            boxShadow: boxShadow),
        child: CupertinoButton(
            color: backgroundColor ?? AppColors.buttonsPrimaryFill,
            alignment: alignment ?? Alignment.center,
            padding: padding ??
                EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            borderRadius: BorderRadius.circular(radius ?? 12.r),
            onPressed: onPressed,
            pressedOpacity: isOpacity == true ? 1.0 : null, minimumSize: Size(0, 0),
            child: buildContent(context)),
      );
    }

    // If current platform is android
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(boxShadow: boxShadow),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            overlayColor: isOpacity == true ? Colors.transparent : null,
            alignment: alignment,
            backgroundColor: backgroundColor ?? AppColors.buttonsPrimaryFill,
            padding: padding ??
                EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius ?? 12.r),
              side: BorderSide(width: borderWidth ?? 1.w, color: borderColor),
            ),
          ),
          onPressed: onPressed,
          child: buildContent(context)),
    );
  }
}
