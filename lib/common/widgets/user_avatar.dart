import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  final String? imageUrl;
  final AvatarType type;

  const UserAvatar({
    super.key,
    required this.type,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null &&
        imageUrl!.isNotEmpty &&
        imageUrl != Assets.images.defaultAvatar.path;

    return SizedBox(
      width: type.getSizeByType.width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Backgrounds.backgroundsTertiary,
        ),
        child: ClipOval(
          child: hasImage
              ? _buildImage(imageUrl!)
              : Image.asset(Assets.images.defaultAvatar.path,
                  fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.isEmpty || path == Assets.images.defaultAvatar.path) {
      return Image.asset(Assets.images.defaultAvatar.path, fit: BoxFit.cover);
    }

    if (path.startsWith('http')) {
      return CustomCachedImage(imagePath: path, fit: BoxFit.cover);
    }

    if (path.startsWith('/')) {
      return Image.file(
        File(path),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          final String imageUrl = ApiConsts.imageUrl + path;
          return CustomCachedImage(imagePath: imageUrl, fit: BoxFit.cover);
        },
      );
    }

    return Image.asset(path, fit: BoxFit.cover);
  }
}
