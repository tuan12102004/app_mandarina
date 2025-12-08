import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../lesson/domain/usecase/get_all_class_today_usecase.dart';

class TodayClassPage extends StatefulWidget {
  const TodayClassPage({super.key});

  @override
  State<TodayClassPage> createState() => _TodayClassPageState();
}

class _TodayClassPageState extends State<TodayClassPage> {
  late final PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams> _todayClassPaginator;
  late final ScrollController _scrollController;
  final int limit = 10;

  @override
  void initState() {
    super.initState();
    _todayClassPaginator = sl<PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams>>();
    _scrollController = ScrollController()..addListener(_onScroll);

    _loadTodayClasses();
  }

  void _loadTodayClasses({bool refresh = true}) {
    final today = DateTime.now();
    final todayStr = "${today.year}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}";

    final event = refresh
        ? LoadInitial(
      usecase: sl<GetAllClassTodayUsecase>(),
      limit: limit,
      param: GetAllClassTodayParams(date: todayStr, status: 'pending'),
    )
        : LoadMore(
      usecase: sl<GetAllClassTodayUsecase>(),
      limit: limit,
      param: GetAllClassTodayParams(date: todayStr, status: 'pending'),
    );

    _todayClassPaginator.add(event);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent) {
      _loadTodayClasses(refresh: false);
    }
  }

  Future<void> _onRefresh() async {
    _loadTodayClasses();
    await Future.delayed(const Duration(milliseconds: 400));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _todayClassPaginator,
      child: Scaffold(
        appBar: const CustomAppbar(title: Text('Lớp học hôm nay')),
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          child: BlocBuilder<PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams>, PaginatorState<LessonSessionEntity>>(
            builder: (context, state) {
              final todayClass = state.items;
              final isLoading = state.isLoading;

              if (isLoading && todayClass.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (todayClass.isEmpty) {
                return const Center(child: Text('Hôm nay chưa có lớp'));
              }
              return ListView.separated(
                controller: _scrollController,
                padding:  EdgeInsets.all(16.w),
                itemBuilder: (_, index) {
                  if (index < todayClass.length) {
                    final classEntity = todayClass[index];
                    return HorizontalCard(
                      todayClassCard: classEntity,
                      onPressed: () async {
                        final result = await context.push<bool>(
                          '/home/detail-class',
                          extra: {'id': classEntity.id},
                        );
                        if (result == true) {
                          _loadTodayClasses();
                        }
                      },
                    );
                  } else {
                    return  Padding(
                      padding: EdgeInsets.all(8.0.w),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                },
                separatorBuilder: (_, __) =>  SizedBox(height: 12.h),
                itemCount: state.isLoadMore ? todayClass.length + 1 : todayClass.length,
              );
            },
          ),
        ),
      ),
    );
  }
}
