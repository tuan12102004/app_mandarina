import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/notification/presentation/bloc/notification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';


import '../widget/detail_noti/notification_detail_content.dart';
import '../widget/detail_noti/notification_header_image.dart';

class NotificationDetailPage extends StatefulWidget {
  final int id;

  const NotificationDetailPage({
    super.key,
    required this.id,
  });

  @override
  State<NotificationDetailPage> createState() =>
      _NotificationDetailPageState();
}

class _NotificationDetailPageState extends State<NotificationDetailPage> {
  late final NotificationBloc _notificationBloc;

  @override
  void initState() {
    super.initState();
    _notificationBloc = sl<NotificationBloc>()
      ..add(NotificationEvent.detailNotification(id: widget.id));
  }

  Future<void> _onRefresh() async {
    _notificationBloc.add(
      NotificationEvent.detailNotification(id: widget.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _notificationBloc,
      child: BlocListener<NotificationBloc, NotificationState>(
        listener: _onListen,
        child: Scaffold(
          appBar: CustomAppbar(
            title: const Text('Chi tiết thông báo'),
            actions: [
              IconButton(
                icon: Icon(Icons.delete, size: 24.sp),
                onPressed: () => _showDeleteDialog(context),
              ),
            ],
          ),
          body: BlocBuilder<NotificationBloc, NotificationState>(
            builder: _buildBody,
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, NotificationState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final notification = state.detailNotification;
    if (notification == null) {
      return const Center(child: Text('Không có thông tin'));
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NotificationHeaderImage(image: notification.image),
            SizedBox(height: 8.h),
            NotificationDetailContent(
              title: notification.title ?? '',
              createdAt: notification.createdAt ?? '',
              message: notification.message ?? '',
            ),
          ],
        ),
      ),
    );
  }

  void _onListen(BuildContext context, NotificationState state) {
    if (state.isDeleted && state.deletedId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.pop(true);
      });
    }
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => CustomOkCancelDialog(
        title: 'Xóa thông báo',
        content: 'Bạn có chắc chắn muốn xóa thông báo này không?',
        cancelText: 'Hủy',
        confirmText: 'Xóa',
        confirmColor: AppColors.brandsPrimaryCoralRed,
        onConfirm: () {
          _notificationBloc.add(
            NotificationEvent.deleteNotification(id: widget.id),
          );
        },
      ),
    );
  }
}

