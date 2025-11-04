import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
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
  final List<TeacherEntity> teacher = [
    TeacherEntity(
      id: 1,
      fullname: 'Phương Tuấn',
      phone: '0123 456 789',
      birthday: null,
      gender: null,
      status: null,
      avatar: '',
      email: 'phuongtuan@gmail.com',
      address: '',
    ),
  ];
  final List<ClassEntity> classroomHistory = List.generate(
    10,
    (index) => ClassEntity(
      id: index,
      status: ClassStatus.finished,
      className: 'Lớp 12A2',
      courseName: 'HSK 1',
      meetingLink: 'Zoom666',
      startTime: DateTime.now().copyWith(hour: 16, minute: 0),
      endTime: DateTime.now().copyWith(hour: 18, minute: 0),
      sessionDate:
          DateTime.now().copyWith(day: 25 + (index % 3), month: 4, year: 2025),
      imageUrl: '',
      classCode: '01234',
      studentCount: 32,
    ),
  );
  @override
  Widget build(BuildContext context) {
    return BackgroundAuth(
      avatarType: AuthAvatarType.userAvatar,
      imageUrl: Assets.images.defaultAvatar.path,
      child: Column(
        children: [
          Text(
            teacher[0].fullname ?? '',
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
                            Text(teacher[0].phone ?? '')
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
                            Text(teacher[0].email ?? '')
                          ]),
                        ),
                      ],
                    ),
                  ),
                ),
                OptionsList(
                  options: getProfileOptions(context, classroomHistory),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
