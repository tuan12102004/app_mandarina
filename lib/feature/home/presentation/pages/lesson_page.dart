import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/lesson_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/detail_class/vocab_card_list.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/shared/input_with_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LessonPage extends StatefulWidget {
  final LessonEntity lesson;
  const LessonPage({super.key, required this.lesson});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  late final TextEditingController _lessonNameController;
  final _lessonNameNode = FocusNode();
  bool _isEditing = false;
  late List<VocabEntity> _vocabs;

  @override
  void initState() {
    super.initState();
    _lessonNameController =
        TextEditingController(text: widget.lesson.name ?? '');
    _vocabs = List.from(widget.lesson.vocabs);
  }

  @override
  void dispose() {
    _lessonNameController.dispose();
    _lessonNameNode.dispose();
    super.dispose();
  }

  void _navigateAndAddVocab() async {
    final newVocab = await context.push('/home/detail-class/add-vocab');

    if (newVocab != null && newVocab is VocabEntity) {
      setState(() {
        _vocabs.add(newVocab);
      });
    }
  }

  void _navigateAndAdjustVocab(VocabEntity vocabToAdjust, int index) async {
    final result = await context.push<VocabEntity?>(
      '/home/detail-class/vocab', 
      extra: vocabToAdjust,
    );

    if (!mounted) return; 

    if (result == null) {
      setState(() {
        _vocabs.removeAt(index);
      });
    } else if (result is VocabEntity) {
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
            title:  Text('Bài học'),
          ),
          body: SafeArea(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                spacing: 32.h,
                children: [
                  Column(
                    spacing: 12.h,
                    children: [
                      InputWithLabel(
                        label: "Tên bài học",
                        focusNode: _lessonNameNode,
                        controller: _lessonNameController,
                        hintText: widget.lesson.name,
                        readOnly: !_isEditing,
                        suffixIcon: CustomAdaptiveTapEffect(
                            onPressed: () {
                              setState(() {
                                _isEditing = !_isEditing;
                                if (_isEditing) {
                                  _lessonNameNode.requestFocus();
                                } else {
                                  _lessonNameNode.unfocus();
                                }
                              });
                            },
                            child: Icon(
                              _isEditing ? Icons.check : Icons.edit,
                              color: Texts.textsSecondary,
                              size: 22.sp,
                            )),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(title: "Từ vựng"),
                      VocabCardList(
                        vocabs: _vocabs,
                        onAddVocab: _navigateAndAddVocab,
                        onVocabTapped: _navigateAndAdjustVocab,
                      )
                    ],
                  )
                ],
              ),
            ),
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: _onSaveLesson,
              width: double.infinity,
              text: "Lưu bài học",
            ),
          )),
    );
  }

  void _onSaveLesson() {
    if (_lessonNameController.text.isNotEmpty) {
      final updatedLesson = LessonEntity(
        id: widget.lesson.id,
        name: _lessonNameController.text,
      );
      context.pop(updatedLesson);
    }
  }
}
