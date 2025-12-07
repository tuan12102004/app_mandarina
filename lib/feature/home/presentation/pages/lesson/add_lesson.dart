import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../course_lessons/domain/entities/course_lesson_entity.dart';
import '../../../../profile/domain/entities/profile_entity.dart';
import '../../../../profile/presentation/blocs/profile_bloc.dart';
import '../../../../vocabulary/domain/entities/detail_vocab_args.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';

class AddLesson extends StatefulWidget {
  const AddLesson({super.key});

  @override
  State<AddLesson> createState() => _AddLessonState();
}

class _AddLessonState extends State<AddLesson> {
  final _lessonNameNode = FocusNode();
  final _lessonNameCon = TextEditingController();
  final List<HanziEntity> _vocabs = [];

  late final ProfileBloc profileBloc;

  @override
  void initState() {
    super.initState();
    profileBloc = sl<ProfileBloc>();
    profileBloc.add(ProfileEvent.getProfile());
  }

  @override
  void dispose() {
    _lessonNameNode.dispose();
    _lessonNameCon.dispose();
    super.dispose();
  }

  void _onAddLesson() {
    if (_lessonNameCon.text.isEmpty) return;

    final newLesson = CourseLessonEntity(
      id: DateTime.now().millisecondsSinceEpoch,
      title: _lessonNameCon.text,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showAppSnackbar(
        context,
        content: "Thêm bài học thành công!",
        snackbarType: SnackbarType.success,
      );
    });

    context.pop(newLesson);
  }

  void _navigateAndAddVocab() async {
    final result = await context.push<List<HanziEntity>>(
      '/home/detail-class/add-list-vocab',
      extra: _vocabs,
    );

    if (!mounted || result == null || result.isEmpty) return;

    setState(() {
      final existingIds = _vocabs.map((e) => e.id).toSet();
      _vocabs.addAll(result.where((e) => !existingIds.contains(e.id)));
    });
  }

  void _navigateAndAdjustVocab(HanziEntity selectedVocab, int index, ProfileEntity profile) async {
    final result = await context.push<dynamic>(
      '/home/detail-class/detail-vocab',
      extra: DetailVocabArgs(
        vocabItem: selectedVocab,
        currentUser: profile,
      ),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        _vocabs.removeAt(index);
      });
    } else if (result is HanziEntity) {
      setState(() {
        _vocabs[index] = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: profileBloc,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final profile = state.profile;
          return UnfocusWidget(
            child: Scaffold(
              appBar: const CustomAppbar(title: Text('Thêm bài học')),
              body: SafeArea(
                child: SingleChildScrollView(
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
                            onVocabTapped: (vocab, idx) {
                              _navigateAndAdjustVocab(vocab, idx, profile!);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: CustomAdaptiveButton(
                  onPressed: _onAddLesson,
                  width: double.infinity,
                  text: "Thêm bài học",
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
