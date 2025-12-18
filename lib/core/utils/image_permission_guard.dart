import 'package:app_madarin_3081_staff/core/utils/show_app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../common/blocs/permission/permission_bloc.dart';
import '../../common/enums/dialog_type.dart';
import '../di/service_locator.dart';

class ImagePermissionGuard extends StatelessWidget {
  final VoidCallback onGranted;

  const ImagePermissionGuard({
    super.key,
    required this.onGranted,
  });

  @override
  Widget build(BuildContext context) {
    final permissionBloc = sl<PermissionBloc>();

    return BlocListener<PermissionBloc, PermissionState>(
      bloc: permissionBloc,
      listener: (context, state) {
        state.whenOrNull(
          granted: () {
            onGranted();
          },

          // ❌ Không làm gì khi user bấm "Không cho phép"
          denied: () {},

          // ⚠️ Chỉ can thiệp khi user chọn "Không hỏi lại"
          permanentlyDenied: () {
            showAppDialog(
              context,
              title: 'Cần cấp quyền',
              content: 'Vui lòng vào Cài đặt để cấp quyền Camera/Ảnh',
              type: DialogType.ok,
              onConfirm: () {
                permissionBloc.add(OpenAppSettings());
              },
            );
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
