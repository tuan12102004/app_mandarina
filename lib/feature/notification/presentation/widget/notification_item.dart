import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../common/widgets/custom_ok_cancel_dialog.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/notificatione_entity.dart';
import '../bloc/notification_bloc.dart';

class NotificationItem extends StatelessWidget {
  final NotificationEntity item;

  const NotificationItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final isRead = item.status == 'Đã đọc';
    final notificationBloc = context.read<NotificationBloc>();
    return Slidable(
      key: ValueKey(item.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.2,
        children: [
          CustomSlidableAction(
            onPressed: (context) =>
                _showDeleteDialog(context, notificationBloc),
            backgroundColor: Buttons.buttonsPrimaryFill,
            foregroundColor: Buttons.buttonsPrimaryLabel,
            child: Icon(Icons.delete, size: 24.sp),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Miscellaneous.miscellaneousGeneralsBorder,
              width: 0.3.w,
            ),
          ),
        ),
        child: ListTile(
          splashColor: ColorRamp.coralRed300,
          contentPadding:
              EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          leading: Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color:
                  isRead ? ColorRamp.coralRed300 : Brands.brandsPrimaryCoralRed,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none, color: Colors.white),
          ),
          title: Text(
            item.title ?? '',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: isRead ? FontWeight.w400 : FontWeight.w600,
                ),
          ),
          subtitle: Text(
            item.shortMessage ?? '',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                DateFormat('EEEE', 'vi')
                    .format(DateTime.parse(item.createdAt!).toLocal()),
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Text(
                DateFormat('HH:mm')
                    .format(DateTime.parse(item.createdAt!).toLocal()),
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
          onTap: () async {
            // Mark as read
            notificationBloc.add(DetailNotification(id: item.id!));
            // Push detail page
            final result = await context.push<bool>(
              '/notification/detail-notification',
              extra: {
                'id': item.id,
              },
            );
            if (result == true) {
              final paginatorBloc =
              context.read<PaginatorBloc<NotificationEntity, NoParam>>();

              paginatorBloc.add(
                UpdateItems(
                  newItems: paginatorBloc.state.items
                      .where((e) => e.id != item.id)
                      .toList(),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    NotificationBloc notificationBloc,
  ) async {
    final paginatorBloc =
        context.read<PaginatorBloc<NotificationEntity, NoParam>>();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => CustomOkCancelDialog(
        title: 'Xóa thông báo',
        content: 'Bạn có chắc muốn xóa thông báo này không?',
        cancelText: 'Hủy',
        confirmText: 'Xóa',
        confirmColor: AppColors.brandsPrimaryCoralRed,
        onConfirm: () {
          paginatorBloc.add(
            UpdateItems(
              newItems: paginatorBloc.state.items
                  .where((e) => e.id != item.id)
                  .toList(),
            ),
          );

          notificationBloc.add(DeleteNotification(id: item.id!));

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (Navigator.of(dialogContext).canPop()) {
              Navigator.of(dialogContext).pop();
            }
          });
        },
      ),
    );
  }
}
