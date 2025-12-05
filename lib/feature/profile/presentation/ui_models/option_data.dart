import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/ui_models/option_item.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/on_logout.dart';
import '../../../../core/utils/show_app_dialog.dart';

List<OptionItem> getProfileOptions(BuildContext context, List<ClassEntity> classroomHistory) {
  void navigate(String path) {
    context.push(path);
  }

  void handleLogout() {
    showAppDialog(
      context,
      title: 'Đăng xuất',
      content: 'Bạn muốn đăng xuất?',
      onConfirm: () => onLogout(context),
    );  }

  return [
    OptionItem(
        prefixIcon: Icons.person,
        optionName: 'Chỉnh sửa thông tin cá nhân',
        onPressed: () {}
        // onPressed: () => navigate('/profile/my-profile'),
        ),
    OptionItem(
        prefixIcon: Icons.history,
        optionName: 'Lịch sử dạy',
        onPressed: () =>  context.push('/profile/history-teaches', extra: classroomHistory)),
    OptionItem(
        prefixIcon: Icons.contact_phone,
        optionName: 'Liên lạc',
        onPressed: () {}),
    OptionItem(
        prefixIcon: Icons.password, optionName: 'Mật khẩu', onPressed: () {}),
    OptionItem(
      onPressed: handleLogout,
      isLogout: true,
      optionName: 'Đăng xuất',
      prefixIcon: Icons.logout,
    ),
  ];
}
