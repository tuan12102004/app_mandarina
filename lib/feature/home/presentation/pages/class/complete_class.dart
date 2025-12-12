import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../../../lesson/domain/usecase/get_all_classes_from_teaching_days_usecase.dart';


class CompleteClassPage extends StatefulWidget {
  const CompleteClassPage({super.key});

  @override
  State<CompleteClassPage> createState() => _CompleteClassPageState();
}

class _CompleteClassPageState extends State<CompleteClassPage> {
  late final PaginatorBloc<LessonSessionEntity, GetAllClassesFromTeachingDaysParams> _completedClassPaginator;
  late final ScrollController _scrollController;
  final int limit = 10;

  Map<DateTime, List<LessonSessionEntity>> groupedClasses = {};

  @override
  void initState() {
    super.initState();
    _completedClassPaginator = sl<PaginatorBloc<LessonSessionEntity, GetAllClassesFromTeachingDaysParams>>();
    _scrollController = ScrollController()..addListener(_onScroll);
    _loadCompletedClasses();
  }

  void _loadCompletedClasses({bool refresh = true}) {
    final event = refresh
        ? LoadInitial(
      usecase: sl<GetAllClassesFromTeachingDaysUsecase>(),
      limit: limit,
      param: GetAllClassesFromTeachingDaysParams(status: 'completed'),
    )
        : LoadMore(
      usecase: sl<GetAllClassesFromTeachingDaysUsecase>(),
      limit: limit,
      param: GetAllClassesFromTeachingDaysParams(status: 'completed'),
    );
    _completedClassPaginator.add(event);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent) {
      _loadCompletedClasses(refresh: false);
    }
  }

  Future<void> _onRefresh() async {
    _loadCompletedClasses();
    await Future.delayed(const Duration(milliseconds: 400));
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  void _groupClassesByDate(List<LessonSessionEntity> classes) {
    groupedClasses.clear();
    for (var session in classes) {
      if (session.date != null) {
        final date = DateTime(session.date!.year, session.date!.month, session.date!.day);
        groupedClasses[date] ??= [];
        groupedClasses[date]!.add(session);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _completedClassPaginator,
      child: Scaffold(
        appBar: const CustomAppbar(title: Text('Lịch sử dạy')),
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          child: BlocBuilder<PaginatorBloc<LessonSessionEntity, GetAllClassesFromTeachingDaysParams>,
              PaginatorState<LessonSessionEntity>>(
            builder: (context, state) {
              final completedClasses = state.items;
              final isLoading = state.isLoading;

              if (isLoading && completedClasses.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (completedClasses.isEmpty) {
                return const Center(child: Text('Chưa có buổi học nào'));
              }

              _groupClassesByDate(completedClasses);

              final dateKeys = groupedClasses.keys.toList()..sort((a, b) => b.compareTo(a));

              return ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: dateKeys.length + (state.isLoadMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= dateKeys.length) {
                    return  Padding(
                      padding: EdgeInsets.all(8.0.w),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final date = dateKeys[index];
                  final classesOnThisDate = groupedClasses[date]!;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20.h,
                    children: [
                      SectionHeader(
                        title: 'Ngày ${formatDate(date)}',
                        action: false,
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 16.h),
                        child: CompleteClassCardList(
                          scroll: const NeverScrollableScrollPhysics(),
                          completeClassesList: classesOnThisDate,
                          maxLength: classesOnThisDate.length,
                          onPressed: (session) {
                            context.push(
                              '/home/detail-class-completed',
                              extra: {'id': session.id},
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
