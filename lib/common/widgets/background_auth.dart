import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum LogoAlignment {
  top,
  center,
}

class BackgroundAuth extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final LogoAlignment logoAlignment;
  final Color? backgroundColor;

  const BackgroundAuth({
    super.key,
    required this.child,
    this.appBar,
    this.logoAlignment = LogoAlignment.top,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: backgroundColor ?? Backgrounds.backgroundsPrimary,
      appBar: appBar,
      body: SingleChildScrollView(
        child: SizedBox(
          height: screenSize.height,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  ClipPath(
                    clipper: AuthScreenClipper(),
                    child: Container(
                      width: screenSize.width,
                      height: screenSize.height * 0.35,
                      color: Brands.brandsPrimaryCoralRed,
                    ),
                  ),
                  Positioned(
                    top: screenSize.height * 0.17,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      Assets.images.logo.path,
                      width: 132.w,
                      height: 132.h,
                      fit: BoxFit.contain,
                    ),
                  )
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthScreenClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    double scaleX = size.width / 393; // Scale theo chiều rộng
    double scaleY = size.height / 262; // Scale theo chiều cao

    path.moveTo(197 * scaleX, -419 * scaleY); // Điểm bắt đầu

    path.cubicTo(409.077 * scaleX, -419 * scaleY, 581 * scaleX,
        -280.656 * scaleY, 581 * scaleX, -110 * scaleY);
    path.cubicTo(581 * scaleX, 30.3775 * scaleY, 464.672 * scaleX,
        148.891 * scaleY, 305.355 * scaleX, 186.526 * scaleY);
    path.cubicTo(288.236 * scaleX, 190.57 * scaleY, 275.657 * scaleX,
        204.959 * scaleY, 267.206 * scaleX, 220.385 * scaleY);
    path.cubicTo(253.618 * scaleX, 245.185 * scaleY, 227.273 * scaleX,
        262 * scaleY, 197 * scaleX, 262 * scaleY);
    path.cubicTo(166.727 * scaleX, 262 * scaleY, 140.381 * scaleX,
        245.185 * scaleY, 126.794 * scaleX, 220.385 * scaleY);
    path.cubicTo(118.342 * scaleX, 204.959 * scaleY, 105.763 * scaleX,
        190.57 * scaleY, 88.6445 * scaleX, 186.526 * scaleY);
    path.cubicTo(-70.672 * scaleX, 148.89 * scaleY, -187 * scaleX,
        30.3773 * scaleY, -187 * scaleX, -110 * scaleY);
    path.cubicTo(-187 * scaleX, -280.656 * scaleY, -15.0773 * scaleX,
        -419 * scaleY, 197 * scaleX, -419 * scaleY);
    path.close(); // Đóng path

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
