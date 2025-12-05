import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:flutter/material.dart';
import '../../../../../gen/assets.gen.dart';

class SimpleProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final AvatarType type;

  const SimpleProfileAvatar({
    super.key,
    required this.imageUrl,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final double size = type.getSizeByType.width;

    return ClipOval(
      child: Image.network(
        imageUrl ?? "",
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return Image.asset(
            Assets.images.defaultAvatar.path,
            width: size,
            height: size,
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
