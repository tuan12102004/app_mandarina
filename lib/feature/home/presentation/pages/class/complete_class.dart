import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/blocs/paginator/paginator_bloc.dart';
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
        appBar: const CustomAppbar(title: Text('Các buổi đã dạy')),
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          child: BlocBuilder<PaginatorBloc<LessonSessionEntity, GetAllClassesFromTeachingDaysParams>, PaginatorState<LessonSessionEntity>>(
            builder: (context, state) {
              final completedClasses = state.items;
              final isLoading = state.isLoading;

              if (isLoading && completedClasses.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (completedClasses.isEmpty) {
                return const Center(child: Text('Chưa có buổi học nào'));
              }

              return ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemBuilder: (_, index) {
                  if (index < completedClasses.length) {
                    final classEntity = completedClasses[index];
                    return HorizontalCard(
                      todayClassCard: classEntity,
                      onPressed: () {
                        context.push('/home/detail-class-completed', extra: {'id': classEntity.id});
                      },
                    );
                  } else {
                    // LoadMore indicator
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                },
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemCount: state.isLoadMore ? completedClasses.length + 1 : completedClasses.length,
              );
            },
          ),
        ),
      ),
    );
  }
}
