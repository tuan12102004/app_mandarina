import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/profile/profile_bloc.dart';
import '../pages/widget/show_custom_app_dialog.dart';
import 'option_item.dart';
import '../../../../core/utils/on_logout.dart';
import '../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../../profile/domain/entities/profile_entity.dart';
import 'package:go_router/go_router.dart';

List<OptionItem> getProfileOptions(
    BuildContext context,
    List<LessonSessionEntity> classroomHistory, {
      required ProfileEntity profile,
    }) {
  void handleLogout() {
    showLogoutDialog(
      context,
      content: 'Bạn có chắc chắn muốn đăng xuất?',
      onConfirm: () => onLogout(context),
    );
  }

  return [
    OptionItem(
      prefixIcon: Icons.person,
      optionName: 'Chỉnh sửa thông tin cá nhân',
      onPressed: () async {
        final result = await context.push('/profile/edit-profile', extra: profile);
        if (result == true) {
          context.read<ProfileBloc>().add(const ProfileEvent.getProfile());
        }
      },
    ),
    OptionItem(
      prefixIcon: Icons.history,
      optionName: 'Lịch sử dạy',
      onPressed: () {
        context.push('/home/detail-class/complete-class',
            extra: classroomHistory);
      },
    ),
    OptionItem(
      prefixIcon: Icons.contact_phone,
      optionName: 'Liên lạc',
      onPressed: () {
        context.push('/profile/contact');
      },
    ),
    OptionItem(
      prefixIcon: Icons.password,
      optionName: 'Mật khẩu',
      onPressed: () {
        context.push('/profile/change-password');
      },
    ),
    OptionItem(
      prefixIcon: Icons.logout,
      optionName: 'Đăng xuất',
      isLogout: true,
      onPressed: handleLogout,
    ),
  ];
}