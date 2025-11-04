import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

enum LogoAlignment {
  top,
  center,
}

enum AuthAvatarType { logo, userAvatar }

class BackgroundAuth extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final LogoAlignment logoAlignment;
  final AuthAvatarType avatarType;
  final String? imageUrl;
  const BackgroundAuth({
    super.key,
    required this.child,
    this.avatarType = AuthAvatarType.logo,
    this.appBar,
    this.logoAlignment = LogoAlignment.top,
    this.imageUrl,
  }) : assert(
          avatarType == AuthAvatarType.userAvatar ? imageUrl != null : true,
          'imageUrl must be provided when avatarType is userAvatar',
        );
  Widget _buildAvatar() {
    switch (avatarType) {
      case AuthAvatarType.logo:
        return SizedBox(
          width: 132.w,
          child: AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(
                          Assets.images.logo.path,
                        ),
                        fit: BoxFit.cover,
                      )))),
        );
      case AuthAvatarType.userAvatar:
        return SizedBox(
            width: 96.w,
            child: AspectRatio(
                aspectRatio: 1 / 1,
                child:
                    UserAvatar(imageUrl: imageUrl!, type: AvatarType.large)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    double topPositioned;
    if (avatarType == AuthAvatarType.logo) {
      topPositioned =
          isTablet ? screenSize.height * 0.2 : screenSize.height * 0.14;
    } else {
      topPositioned =
          isTablet ? screenSize.height * 0.2 : screenSize.height * 0.15;
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar,
      body: CustomScrollView(slivers: [
        SliverToBoxAdapter(
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: double.infinity,
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SvgPicture.asset(
                    avatarType == AuthAvatarType.logo
                        ? Assets.images.clipperAuth
                        : Assets.images.clipperProfile,
                  ),
                ),
              ),
              Positioned(top: topPositioned, child: _buildAvatar())
            ],
          ),
        ),
        SliverPadding(
          padding: avatarType == AuthAvatarType.logo
              ? EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h)
              : EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          sliver: SliverToBoxAdapter(
            child: child,
          ),
        ),
      ]),
    );
  }
}