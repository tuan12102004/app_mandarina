import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CompleteClass extends StatelessWidget {
  final List<ClassEntity> completeClasses;
  const CompleteClass({super.key, required this.completeClasses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(
        title: Text('Các buổi đã dạy'),
      ),
      body: SafeArea(
          child: CompleteClassCardList(
        scroll: const AlwaysScrollableScrollPhysics(),
        completeClassesList: completeClasses,
        maxLength: null,
        onPressed: (classEntity) {
          context
              .push('/home/detail-class', extra: {'detailClass': classEntity});
        },
      )),
    );
  }
}
