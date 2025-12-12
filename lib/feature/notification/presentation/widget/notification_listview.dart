import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../gen/assets.gen.dart';
import '../../domain/entities/notificatione_entity.dart';
import 'notification_item.dart';

class NotificationListView extends StatelessWidget {
  final ScrollController scrollController;
  final Future<void> Function() onRefresh;

  const NotificationListView({
    super.key,
    required this.scrollController,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaginatorBloc<NotificationEntity, NoParam>,
        PaginatorState<NotificationEntity>>(
      builder: (context, state) {
        if (state.isLoading && state.items.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.items.isEmpty) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              children: [
                SizedBox(height: 232.76.h,),
                Center(
                  child: SvgPicture.asset(
                    Assets.images.notification.noti,
                    width: 170.w,
                    height: 160.h,
                  ),
                ),
                SizedBox(height: 20.h),
                 Center(
                  child: Text(
                    'Bạn chưa có thông báo nào',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: onRefresh,
          child: ListView.separated(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            itemCount: state.items.length + (state.isLoadMore ? 1 : 0),
            separatorBuilder: (_, __) => SizedBox(height: 8.h),
            itemBuilder: (context, index) {
              if (index >= state.items.length) {
                return const Center(child: CircularProgressIndicator());
              }

              return NotificationItem(
                item: state.items[index],
              );
            },
          ),
        );
      },
    );
  }
}
