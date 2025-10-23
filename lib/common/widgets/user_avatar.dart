import 'dart:io';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserAvatar extends StatelessWidget {
  final AvatarType type;
  final String? imageURL;

  const UserAvatar({super.key, required this.type, this.imageURL});

  @override
  Widget build(BuildContext context) {
    final hasImage = imageURL != null && imageURL!.isNotEmpty;

    return SizedBox(
      width: type.getSizeByType.width,
      child: AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Backgrounds.backgroundsTertiary,
          ),
          child: ClipOval(
            child: hasImage
                ? _buildImage(imageURL!)
                : Image.asset(
                    Assets.images.defaultAvatar.path,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    final isNetworkImage = path.startsWith('http');

    if (isNetworkImage) {
      return CustomCachedImage(
        imagePath: path,
        fit: BoxFit.cover,
      );
    } else if (path.startsWith('/')) {
      return Image.file(
        File(path),
        fit: BoxFit.cover,
      );
    } else {
      return Image.asset(
        path,
        fit: BoxFit.cover,
      );
    }
  }
}
