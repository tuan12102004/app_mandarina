import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../profile_avatar/profile_avatar.dart';

class HomeHeader extends StatelessWidget {
  final String imageURL;
  final String userName;
  const HomeHeader({
    super.key,
    required this.imageURL,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Avatar
        SimpleProfileAvatar(
          imageUrl: imageURL,
          type: AvatarType.medium,
        ),
        // Label
        Expanded(
            child: Padding(
                padding: EdgeInsets.only(left: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('Xin chào,',
                        style: Theme.of(context).textTheme.bodyLarge),
                    userName.isNotEmpty
                        ? SizedBox(height: 8.h)
                        : SizedBox.shrink(),
                    userName.isNotEmpty
                        ? Text(
                            userName,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                  color: Texts.textsBrand,
                                ),
                          )
                        : SizedBox.shrink(),
                  ],
                ))),
      ],
    );
  }
}
