import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/shimmer_loading/profile_header_shimmer.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile_bloc.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/widgets/custom_shimmer.dart';
import '../../../../core/di/service_locator.dart';
import '../widgets/completed_classes_widget/completed_classes_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  late final ProfileBloc _profileBloc;
  late final LessonBloc _lessonBloc;

  @override
  void initState() {
    super.initState();
    _profileBloc = sl<ProfileBloc>();
    _lessonBloc = sl<LessonBloc>();

    // Load profile
    _profileBloc.add(ProfileEvent.getProfile());

    final todayDate = DateTime.now();
    final todayStr =
        "${todayDate.year}-${todayDate.month.toString().padLeft(2, '0')}-${todayDate.day.toString().padLeft(2, '0')}";

    _lessonBloc.add(LessonEvent.getTodayClass(date: todayStr));
    _lessonBloc.add(LessonEvent.getAllCompletedClass());
    _lessonBloc.add(LessonEvent.getWeeklyClassroomStats());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _profileBloc),
        BlocProvider.value(value: _lessonBloc),
      ],
      child: Scaffold(
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              _profileBloc.add(ProfileEvent.getProfile());
              final todayDate = DateTime.now();
              final todayStr =
                  "${todayDate.year}-${todayDate.month.toString().padLeft(2, '0')}-${todayDate.day.toString().padLeft(2, '0')}";
              _lessonBloc.add(LessonEvent.getTodayClass(date: todayStr));
              _lessonBloc.add(LessonEvent.getAllCompletedClass());
              _lessonBloc.add(LessonEvent.getWeeklyClassroomStats());
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state.isLoading) {
                          return ProfileHeaderShimmer();
                        }
                        if (state.failure != null) {
                          return Center(child: Text('Không thể load profile'));
                        }
                        final avatarUrl = state.profile?.avatar ??
                            Assets.images.defaultAvatar.path;
                        final userName = state.profile?.fullname ?? "User";
                        return HomeHeader(
                            imageURL: avatarUrl, userName: userName);
                      },
                    ),
                    SizedBox(height: 32.h),
                    // Lớp học hôm nay
                    BlocBuilder<LessonBloc, LessonState>(
                      builder: (context, state) {
                        final todayClass = state.todayClassList;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionHeader(
                              title: "Lớp học hôm nay",
                              action: true,
                              onPressed: () {
                                context.push(
                                  '/home/detail-class/today-class',
                                  extra: todayClass,
                                );
                              },
                            ),
                            SizedBox(height: 12.h),
                            if (state.isLoading) ...{
                              Center(
                                child: CustomShimmer(
                                  isLoading: true,
                                  child: Container(
                                    width: 318.w,
                                    height: 156.h,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              )
                            } else if (todayClass.isEmpty) ...{
                              Center(child: Text('Hôm nay chưa có lớp'))
                            } else ...{
                              HorizontalCardList(
                                scrollDirection: Axis.horizontal,
                                maxLength: todayClass.length,
                                todayClassesList: todayClass,
                                  onPressed: (classEntity) async {
                                    final result = await context.push<bool>(
                                      '/home/detail-class',
                                      extra: {'id': classEntity.id},
                                    );

                                    if (result == true) {
                                      _profileBloc.add(ProfileEvent.getProfile());
                                      final todayDate = DateTime.now();
                                      final todayStr =
                                          "${todayDate.year}-${todayDate.month.toString().padLeft(2, '0')}-${todayDate.day.toString().padLeft(2, '0')}";
                                      _lessonBloc.add(LessonEvent.getTodayClass(date: todayStr));
                                      _lessonBloc.add(LessonEvent.getAllCompletedClass());
                                      _lessonBloc.add(LessonEvent.getWeeklyClassroomStats());
                                    }
                                  }

                              )
                            }
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 32.h),

                    // Thống kê tại trung tâm
                    SectionHeader(
                        title: "Thống kê tại trung tâm", action: false),
                    SizedBox(height: 12.h),
                    BlocBuilder<LessonBloc, LessonState>(
                      builder: (context, state) {
                        final dashboard = state.dashboardPendingEntity;
                        if (state.isLoading) {
                          return Center(
                            child: Row(
                              spacing: 16.w,
                              children: [
                                CustomShimmer(
                                  isLoading: true,
                                  child: Container(
                                    width: 172.5.w,
                                    height: 117.h,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                                CustomShimmer(
                                  isLoading: true,
                                  child: Container(
                                    width: 172.5.w,
                                    height: 117.h,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        if (dashboard == null) {
                          return const Center(child: Text('Không có'));
                        }
                        return Row(
                          children: [
                            Expanded(
                                child: TotalSessionCard(
                                    texTotalPending:
                                        dashboard.totalPending ?? 0)),
                            SizedBox(width: 16.w),
                            Expanded(
                                child: SessionPerWeekCard(
                                    pendingThisWeek:
                                        dashboard.pendingThisWeek ?? 0)),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 32.h),
                    BlocBuilder<LessonBloc, LessonState>(
                      builder: (context, state) {
                        final completedClasses = state.completedClassList;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionHeader(
                              title: "Các buổi đã dạy",
                              action: true,
                              onPressed: () {
                                context.push(
                                  '/home/detail-class/complete-class',
                                  extra: completedClasses,
                                );
                              },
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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
