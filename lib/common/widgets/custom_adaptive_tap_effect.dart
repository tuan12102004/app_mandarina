import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAdaptiveTapEffect extends StatelessWidget {
  final Widget? child;
  final VoidCallback onPressed;
  final AlignmentGeometry alignment;
  final VoidCallback? onLongPress;
  final bool? isOpacity;
  final String? text;
  final Icon? preffixWidget;
  final Icon? suffixWidget;
  final TextStyle? style;
  final bool? isPositionTitle;
  final EdgeInsetsGeometry? padding;

  const CustomAdaptiveTapEffect({
    super.key,
    this.child,
    required this.onPressed,
    this.alignment = Alignment.center,
    this.onLongPress,
    this.isOpacity,
    this.preffixWidget,
    this.suffixWidget,
    this.text,
    this.style,
    this.isPositionTitle,
    this.padding,
  }) : assert(child == null || text == null,
            'Cannot provide both a child and a text widget.');

  @override
  Widget build(BuildContext context) {
    Widget buildContent(BuildContext context) {
      if (child != null) {
        return child!;
      }

      final textWidget = Text(
        text ?? '',
        style: style ??
            Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: Buttons.buttonsPlainLabel),
      );
      return Row(
        mainAxisAlignment: isPositionTitle == true
            ? MainAxisAlignment.end
            : MainAxisAlignment.center,
        mainAxisSize:
            isPositionTitle == true ? MainAxisSize.max : MainAxisSize.min,
        children: [
          if (preffixWidget != null) ...[
            preffixWidget!,
            SizedBox(
              width: 3.w,
            )
          ],
          textWidget,
          SizedBox(
            width: 6.w,
          ),
          if (suffixWidget != null) ...[
            suffixWidget!,
          ],
        ],
      );
    }

    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    // If current platform is iOS
    if (isIOS) {
      return CupertinoButton(
        onLongPress: onLongPress,
        color: Colors.transparent,
        alignment: alignment,
        padding: padding ?? EdgeInsets.zero,
        onPressed: onPressed,
        pressedOpacity: isOpacity == true ? 1.0 : null, minimumSize: Size(0, 0),
        child: buildContent(context),
      );
    }

    // If current platform is android
    return ElevatedButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        alignment: alignment,
        elevation: 0,
        minimumSize: Size.zero,
        padding: padding ?? EdgeInsets.zero,
        overlayColor: isOpacity == true ? Colors.transparent : null,
        visualDensity: VisualDensity.compact,
      ),
      child: buildContent(context),
    );
  }
}
