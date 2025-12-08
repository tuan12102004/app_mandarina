import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../common/widgets/custom_shimmer.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../../../lesson/domain/usecase/get_all_class_today_usecase.dart';
import '../../../../lesson/domain/usecase/get_all_classes_from_teaching_days_usecase.dart';
import '../../../../lesson/presentation/blocs/lesson_bloc.dart';
import '../../widgets/completed_classes_widget/completed_classes_widget.dart';
import '../../widgets/home_page/home_header.dart';
import '../../widgets/home_page/session_per_week_card.dart';
import '../../widgets/home_page/today_class/horizontal_card_list.dart';
import '../../widgets/home_page/total_session_card.dart';
import '../../widgets/shared/section_header.dart';
import '../../../../profile/presentation/blocs/profile_bloc.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>  with AutomaticKeepAliveClientMixin{
  late final ProfileBloc _profileBloc;
  late final LessonBloc _lessonBloc;
  late final PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams>
      _todayClassPaginator;
  late final PaginatorBloc<LessonSessionEntity,
      GetAllClassesFromTeachingDaysParams> _completedClassPaginator;

  @override
  void initState() {
    super.initState();

    _profileBloc = sl<ProfileBloc>();
    _lessonBloc = sl<LessonBloc>();
    _todayClassPaginator =
        sl<PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams>>();
    _completedClassPaginator = sl<
        PaginatorBloc<LessonSessionEntity,
            GetAllClassesFromTeachingDaysParams>>();

    _profileBloc.add(ProfileEvent.getProfile());
    _lessonBloc.add(LessonEvent.getWeeklyClassroomStats());

    _loadTodayClasses();
    _loadCompletedClasses();
  }

  void _loadTodayClasses() {
    final today = DateTime.now();
    final todayStr =
        "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    _todayClassPaginator.add(
      LoadInitial(
        usecase: sl<GetAllClassTodayUsecase>(),
        limit: 4,
        param: GetAllClassTodayParams(date: todayStr, status: 'pending'),
      ),
    );
  }

  void _loadCompletedClasses() {
    _completedClassPaginator.add(
      LoadInitial(
        usecase: sl<GetAllClassesFromTeachingDaysUsecase>(),
        limit: 7,
        param: GetAllClassesFromTeachingDaysParams(status: 'completed'),
      ),
    );
  }

  Future<void> _onRefresh() async {
    _profileBloc.add(ProfileEvent.getProfile());
    _loadTodayClasses();
    _loadCompletedClasses();
    _lessonBloc.add(LessonEvent.getWeeklyClassroomStats());
    await Future.delayed(const Duration(milliseconds: 400));
  }

  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {

    super.build(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _profileBloc),
        BlocProvider.value(value: _lessonBloc),
        BlocProvider.value(value: _todayClassPaginator),
        BlocProvider.value(value: _completedClassPaginator),
      ],
      child: Scaffold(
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // PROFILE HEADER
                  BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      return CustomShimmer(
                        isLoading: state.isLoading,
                        child: state.failure != null
                            ? const Center(
                                child: Text('Không thể load profile'))
                            : HomeHeader(
                                imageURL: state.profile?.avatar ??
                                    Assets.images.defaultAvatar.path,
                                userName:
                                    state.profile?.fullname ?? "Người dùng",
                              ),
                      );
                    },
                  ),
                  SizedBox(height: 32.h),

                  // TODAY CLASS
                  BlocBuilder<
                      PaginatorBloc<LessonSessionEntity,
                          GetAllClassTodayParams>,
                      PaginatorState<LessonSessionEntity>>(
                    bloc: _todayClassPaginator,
                    builder: (context, state) {
                      final todayClass = state.items;
                      return Column(
                        spacing: 32.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            spacing: 12.h,
                            children: [
                              SectionHeader(
                                title: "Lớp học hôm nay",
                                action: true,
                                onPressed: () => context.push(
                                    '/home/detail-class/today-class',
                                    extra: todayClass),
                              ),
                              if (state.isLoading)
                                SizedBox(
                                  height: 156.h,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 4,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(width: 16.w),
                                    itemBuilder: (_, __) => CustomShimmer(
                                      isLoading: true,
                                      child: Container(
                                        width: 318.w,
                                        height: 156.h,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade300,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              else if (todayClass.isEmpty)
                                const Center(child: Text('Hôm nay chưa có lớp'))
                              else
                                HorizontalCardList(
                                  scrollDirection: Axis.horizontal,
                                  maxLength: todayClass.length,
                                  todayClassesList: todayClass,
                                  onPressed: (classEntity) async {
                                    final profile = _profileBloc.state.profile;
                                    print("hjahahaha name: ${profile?.id}, avatar: ${profile?.avatar}");                                    final result = await context.push<bool>(
                                      '/home/detail-class',
                                      extra: {
                                        'id': classEntity.id,
                                        'currentUser': profile?.id,
                                      },
                                    );
                                    if (result == true) _onRefresh();
                                  },
                                ),
                            ],
                          ),
                          // DASHBOARD
                          Column(
                            spacing: 12.h,
                            children: [
                              SectionHeader(
                                  title: "Thống kê tại trung tâm",
                                  action: false),
                              BlocBuilder<LessonBloc, LessonState>(
                                builder: (context, state) {
                                  return Row(
                                    children: [
                                      Expanded(
                                        child: CustomShimmer(
                                          isLoading: state.isLoading,
                                          child: TotalSessionCard(
                                            texTotalPending: state
                                                    .dashboardPendingEntity
                                                    ?.totalPending ??
                                                0,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16.w),
                                      Expanded(
                                        child: CustomShimmer(
                                          isLoading: state.isLoading,
                                          child: SessionPerWeekCard(
                                            pendingThisWeek: state
                                                    .dashboardPendingEntity
                                                    ?.pendingThisWeek ??
                                                0,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              )
                            ],
                          ),
                          // COMPLETED CLASSES
                          BlocBuilder<
                              PaginatorBloc<LessonSessionEntity,
                                  GetAllClassesFromTeachingDaysParams>,
                              PaginatorState<LessonSessionEntity>>(
                            bloc: _completedClassPaginator,
                            builder: (context, state) {
                              final completedClasses = state.items;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SectionHeader(
                                    title: "Các buổi đã dạy",
                                    action: true,
                                    onPressed: () => context.push(
                                        '/home/detail-class/complete-class',
                                        extra: completedClasses),
                                  ),
                                  SizedBox(height: 12.h),
                                  CompletedClassesWidget(
                                    isLoading: state.isLoading,
                                    completedClasses: completedClasses,
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
