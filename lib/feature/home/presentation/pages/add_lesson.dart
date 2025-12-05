import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../lesson/domain/entities/lesson_entity.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';

class AddLesson extends StatefulWidget {
  const AddLesson({super.key});

  @override
  State<AddLesson> createState() => _AddLessonState();
}

class _AddLessonState extends State<AddLesson> {
  final _lessonNameNode = FocusNode();
  final _lessonNameCon = TextEditingController();
  final List<HanziEntity> _vocabs = [];
  @override
  void dispose() {
    _lessonNameNode.dispose();
    _lessonNameCon.dispose();
    super.dispose();
  }

  void _onAddLesson() {
    if (_lessonNameCon.text.isNotEmpty) {
      final newLesson = LessonEntity(
        id: DateTime.now().millisecondsSinceEpoch,
        title: _lessonNameCon.text,
      );
      context.pop(newLesson);
      showAppSnackbar(  
        context,
        content: "Thêm bài học thành công!",
        snackbarType: SnackbarType.success,
      );
    }
  }

  void _navigateAndAddVocab() async {
    final newVocab = await context.push('/home/detail-class/add-vocab');

    if (newVocab != null && newVocab is HanziEntity) {
      setState(() {
        _vocabs.add(newVocab);
      });
    }
  }

  void _navigateAndAdjustVocab(HanziEntity vocabToAdjust, int index) async {
    final result = await context.push<HanziEntity?>(
      '/home/detail-class/vocab',
      extra: vocabToAdjust,
    );

    if (!mounted) return;

    if (result == null) {
      setState(() {
        _vocabs.removeAt(index);
      });
    } else {
      setState(() {
      _vocabs[index] = result;
    });
    }
  
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
          appBar: const CustomAppbar(
            title: Text('Thêm bài học'),
          ),
          body: SafeArea(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                spacing: 32.h,
                children: [
                  InputWithLabel(
                    label: "Tên bài học",
                    focusNode: _lessonNameNode,
                    controller: _lessonNameCon,
                    hintText: "Điền tên bài học",
                  ),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(title: "Từ vựng"),
                      VocabCardList(
                        vocabs: _vocabs,
                        onAddVocab: _navigateAndAddVocab,
                        onVocabTapped: _navigateAndAdjustVocab,
                      ),
                    ],
                  )
                ],
              ),
            ),
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: _onAddLesson,
              width: double.infinity,
              text: "Thêm bài học",
            ),
          )),
    );
  }
}
