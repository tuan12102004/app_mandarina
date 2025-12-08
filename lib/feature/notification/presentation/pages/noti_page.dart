import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/widgets/custom_appbar.dart';
import '../../../../common/widgets/unfocus_widget.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
        appBar: CustomAppbar(
          title: const Text('Thông báo hệ thống'),
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.done_all,
                  size: 22.sp,
                  color: Miscellaneous.miscellaneousNavBarsBgFill,
                ))
          ],
        ),
      ),
    );
  }
}
