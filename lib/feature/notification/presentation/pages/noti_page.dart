import 'package:app_madarin_3081_staff/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/notification/domain/entities/notificatione_entity.dart';
import 'package:app_madarin_3081_staff/feature/notification/domain/usecase/get_notifications_usecase.dart';
import 'package:app_madarin_3081_staff/feature/notification/presentation/bloc/notification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common/widgets/custom_appbar.dart';
import '../../../../common/widgets/custom_ok_cancel_dialog.dart';
import '../../../../common/widgets/unfocus_widget.dart';
import '../widget/notification_listview.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late final PaginatorBloc<NotificationEntity, NoParam> _notiPaginatorBloc;
  late final NotificationBloc _notificationBloc;
  final ScrollController _scrollController = ScrollController();
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _notiPaginatorBloc = sl<PaginatorBloc<NotificationEntity, NoParam>>();
    _notificationBloc = sl<NotificationBloc>();

    _loadInitial();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent) {
        _loadMore();
      }
    });
  }

  void _loadInitial() {
    _notiPaginatorBloc.add(LoadInitial(
      usecase: sl<GetNotificationsUsecase>(),
      limit: _limit,
      param: NoParam(),
    ));
  }

  void _loadMore() {
    _notiPaginatorBloc.add(LoadMore(
      usecase: sl<GetNotificationsUsecase>(),
      limit: _limit,
      param: NoParam(),
    ));
  }

  Future<void> _onRefresh() async {
    _loadInitial();
    await _notiPaginatorBloc.stream.firstWhere((state) => !state.isLoading);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _notiPaginatorBloc),
        BlocProvider.value(value: _notificationBloc),
      ],
      child: BlocListener<NotificationBloc, NotificationState>(
        listener: _handleNotificationRealtime,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(
              title: const Text('Thông báo hệ thống'),
              actions: [
                BlocBuilder<PaginatorBloc<NotificationEntity, NoParam>,
                    PaginatorState<NotificationEntity>>(
                  builder: (context, pagingState) {
                    final hasUnread = pagingState.items.any((e) => e.status == 'Chưa đọc');
                    return IconButton(
                      onPressed: hasUnread ? () => _showReadAllDialog(context) : null,
                      icon: Icon(Icons.done_all, size: 22.sp, color: Miscellaneous.miscellaneousNavBarsIconFill),
                    );
                  },
                ),
              ],
            ),
            body: NotificationListView(
              scrollController: _scrollController,
              onRefresh: _onRefresh,
            ),
          ),
        ),
      ),
    );
  }

  void _handleNotificationRealtime(BuildContext context, NotificationState state) {
    final paginatorBloc = context.read<PaginatorBloc<NotificationEntity, NoParam>>();

    // === DELETE ===
    if (state.isDeleted && state.deletedId != null) {
      paginatorBloc.add(
        UpdateItems(
          newItems: paginatorBloc.state.items
              .where((e) => e.id != state.deletedId)
              .toList(),
        ),
      );

      _notificationBloc.add(NotificationEvent.resetNotificationFlags());
    }

    // === READ ONE ===
    if (state.detailNotification != null) {
      paginatorBloc.add(
        UpdateItems(
          newItems: paginatorBloc.state.items.map((e) {
            if (e.id == state.detailNotification!.id) {
              return e.copyWith(status: 'Đã đọc');
            }
            return e;
          }).toList(),
        ),
      );

      _notificationBloc.add(NotificationEvent.resetNotificationFlags());
    }

    // === READ ALL ===
    if (state.isSuccess) {
      paginatorBloc.add(
        UpdateItems(
          newItems: paginatorBloc.state.items
              .map((e) => e.copyWith(status: 'Đã đọc'))
              .toList(),
        ),
      );

      _notificationBloc.add(NotificationEvent.resetNotificationFlags());
    }
  }

  void _showReadAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => CustomOkCancelDialog(
        title: 'Đánh dấu đã đọc',
        content: 'Bạn có muốn đọc tất cả thông báo này không?',
        cancelText: 'Hủy',
        confirmText: 'Đồng ý',
        confirmColor: AppColors.brandsPrimaryCoralRed,
        onConfirm: () {
          _notificationBloc.add(UpdateReadAllNotification());
        },
      ),
    );
  }
}

