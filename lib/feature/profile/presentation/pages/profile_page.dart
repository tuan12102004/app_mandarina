import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/ui_models/option_data.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/ui_models/options_list.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return BackgroundAuth(
      avatarType: AuthAvatarType.userAvatar,
      imageUrl: Assets.images.defaultAvatar.path,
      child: Column(
        children: [
          Text(
            '',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: Column(
              spacing: 24.h,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                      border: Border.all(
                          width: .5.w, color: Buttons.buttonsPrimaryFill),
                      borderRadius: BorderRadius.circular(12.r)),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    child: Column(
                      spacing: 12.h,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Row(spacing: 12.w, children: [
                            Icon(
                              Icons.phone_outlined,
                              size: 24.sp,
                              color: Buttons.buttonsPrimaryFill,
                            ),
                            Text('')
                          ]),
                        ),
                        Divider(
                          height: 1.h,
                          thickness: .5.w,
                          color: Miscellaneous.miscellaneousGeneralsBorder,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Row(spacing: 12.w, children: [
                            Icon(
                              Icons.mail_outline,
                              color: Buttons.buttonsPrimaryFill,
                              size: 24.sp,
                            ),
                            Text('')
                          ]),
                        ),
                      ],
                    ),
                  ),
                ),
                OptionsList(
                  options: getProfileOptions(context,[]),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
