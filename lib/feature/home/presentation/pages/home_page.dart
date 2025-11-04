import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  List<ClassEntity> todayClass = List.generate(
    10,
    (index) => ClassEntity(
      id: index,
      imageUrl: Assets.images.circleImg.path,
      status: ClassStatus.upcoming,
      classCode: '01234',
      courseName: 'HSK 1',
      meetingLink: 'Zoom666',
      startTime: DateTime.now().copyWith(hour: 16, minute: 0),
      endTime: DateTime.now().copyWith(hour: 18, minute: 0),
      studentCount: 10,
      sessionDate: DateTime.now().copyWith(day: 25, month: 04, year: 2025),
      className: 'Lớp 12A2',
    ),
  );
  List<ClassEntity> completeClass = List.generate(
    10,
    (index) => ClassEntity(
      id: index,
      status: ClassStatus.finished,
      className: 'Lớp 12A2',
      courseName: 'HSK 1',
      meetingLink: 'Zoom666',
      startTime: DateTime.now().copyWith(hour: 16, minute: 0),
      endTime: DateTime.now().copyWith(hour: 18, minute: 0),
      sessionDate: DateTime.now().copyWith(day: 25, month: 04, year: 2025),
      imageUrl: '',
      classCode: '01234',
      studentCount: 32,
    ),
  );
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: SafeArea(
          child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(spacing: 32.h, children: [
                  HomeHeader(
                      imageURL: Assets.images.defaultAvatar.path,
                      userName: "test"),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(
                          title: "Lớp học hôm nay",
                          action: true,
                          onPressed: () {
                            context.push('/home/detail-class/today-class',
                                extra: todayClass);
                          }),
                      HorizontalCardList(
                        scrollDirection: Axis.horizontal,
                        maxLength: 10,
                        todayClassesList: todayClass,
                        onPressed: (classEntity) {
                          context.push(
                            '/home/detail-class',
                            extra: {
                              'detailClass': classEntity,
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(
                          title: "Thống kê tại trung tâm", action: false),
                      Row(
                        spacing: 16.w,
                        children: [
                          Expanded(child: TotalSessionCard()),
                          Expanded(child: SessionPerWeekCard())
                        ],
                      )
                    ],
                  ),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(
                        title: "Các buổi đã dạy",
                        action: true,
                        onPressed: () {
                          context.push('/home/detail-class/complete-class',
                              extra: completeClass);
                        },
                      ),
                      CompleteClassCardList(
                        scroll: const NeverScrollableScrollPhysics(),
                        completeClassesList: completeClass,
                        maxLength: 3,
                        onPressed: (classEntity) {
                          context.push(
                            '/home/detail-class',
                            extra: {'detailClass': classEntity},
                          );
                        },
                      ),
                    ],
                  ),
                ]),
              ))),
    );
  }
}
