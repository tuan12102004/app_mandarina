import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TodayClass extends StatelessWidget {
  final List<LessonSessionEntity> todayClasses;
  const TodayClass({super.key, required this.todayClasses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(
        title: Text('Lớp học hôm nay'),
      ),
      body: SafeArea(
          child: HorizontalCardList(
        todayClassesList: todayClasses,
        maxLength: null,
        onPressed: (classEntity) {
          context
              .push('/home/detail-class', extra: {'id': classEntity.id});
        },
      )),
    );
  }
}
