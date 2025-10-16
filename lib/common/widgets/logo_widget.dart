import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CircleLogoWidget extends StatelessWidget {
  const CircleLogoWidget({super.key, this.width, this.height});
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.brandsPrimaryCoralRed,
      ),
      child: Image.asset(
        Assets.images.logo.path,
        width: width,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}
