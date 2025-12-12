import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/presentation/blocs/course_lesson_bloc.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../profile/domain/entities/profile_entity.dart';
import '../../../../profile/presentation/blocs/profile/profile_bloc.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';

class AddLesson extends StatefulWidget {
  final String? initialTitle;
  final List<HanziEntity>? initialVocabs;
  final int? lessonId;
  final bool changeButton;
  const AddLesson({
    super.key,
    this.initialTitle,
    this.initialVocabs, this.lessonId, this.changeButton = true,
  });

  @override
  State<AddLesson> createState() => _AddLessonState();
}

class _AddLessonState extends State<AddLesson> {
  final _lessonNameNode = FocusNode();
  final _lessonNameCon = TextEditingController();
  final List<HanziEntity> _vocabs = [];
  final _formKey = GlobalKey<FormState>();

  late final ProfileBloc profileBloc;
  late final CourseLessonBloc _courseLessonBloc;

  @override
  void initState() {
    super.initState();
    profileBloc = sl<ProfileBloc>();
    _courseLessonBloc = sl<CourseLessonBloc>();
    profileBloc.add(ProfileEvent.getProfile());

    _lessonNameCon.text = widget.initialTitle ?? '';
    if (widget.initialVocabs != null) {
      _vocabs.addAll(widget.initialVocabs!);
    }
  }


  @override
  void dispose() {
    _lessonNameNode.dispose();
    _lessonNameCon.dispose();
    super.dispose();
  }

  /// Thêm từ vựng từ trang AddListVocabPage
  void _navigateAndAddVocab() async {
    final result = await context.push<List<HanziEntity>>(
      '/home/detail-class/add-list-vocab',
      extra: _vocabs,
    );

    if (!mounted || result == null) return;

    setState(() {
      _vocabs
        ..clear()
        ..addAll(result);
    });
  }

  /// Chỉnh sửa / xóa từ từ trang DetailVocab
  void _navigateAndAdjustVocab(HanziEntity vocab, int index,
      ProfileEntity profile) async {
    final result = await context.push<dynamic>(
      '/home/detail-class/detail-vocab',
      extra: {
        'vocabId': vocab.id,
        'currentUser': profile,
      },
    );

    if (!mounted || result == null) return;

    setState(() {
      if (result == true) {
        // Xóa từ
        _vocabs.removeAt(index);
      } else if (result is HanziEntity) {
        // Cập nhật từ
        _vocabs[index] = result;
      } else if (result is List<HanziEntity>) {
        // Đồng bộ toàn bộ danh sách
        _vocabs
          ..clear()
          ..addAll(result);
      }
    });
  }

  /// Xác nhận thêm bài học và pop về trang trước
  void _onAddLesson() {
    if (!_formKey.currentState!.validate()) return;
    if (_vocabs.isEmpty) {
      showAppSnackbar(
          context,
          content: 'Vui lòng thêm từ vựng',
          snackbarType: SnackbarType.error
      );
      return;
    }

    _courseLessonBloc.add(
      CourseLessonEvent.addNewCourseLesson(
        title: _lessonNameCon.text.trim(),
        vocabularyIds: _vocabs,
      ),
    );
  }
  void _onUpdateLesson() {
    if (_lessonNameCon.text
        .trim()
        .isEmpty) {
      return;
    }
    _courseLessonBloc.add(
      CourseLessonEvent.updateCourseLesson(
        title: _lessonNameCon.text.trim(),
        vocabularyIds: _vocabs,
        id: widget.lessonId ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: profileBloc,),
        BlocProvider.value(
          value: _courseLessonBloc,),
      ],
      child: BlocListener<CourseLessonBloc, CourseLessonState>(
        listener: _onListenCourseLesson,
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            final profile = state.profile;
            return UnfocusWidget(
              child: Scaffold(
                appBar: const CustomAppbar(title: Text('Thêm bài học')),
                body: SafeArea(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      profileBloc.add(ProfileEvent.getProfile());

                      if (widget.lessonId != null) {
                        _courseLessonBloc.add(
                          CourseLessonEvent.getDetailCourseLesson(id: widget.lessonId!),
                        );
                      }

                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          spacing: 32.h,
                          children: [
                            InputWithLabel(
                              label: "Tên bài học",
                              focusNode: _lessonNameNode,
                              controller: _lessonNameCon,
                              hintText: "Điền tên bài học",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Tên bài học không được để trống';
                                }
                                return null;
                              },
                            ),
                            Column(
                              spacing: 12.h,
                              children: [
                                SectionHeader(title: "Từ vựng"),
                                VocabCardList(
                                  vocabs: _vocabs,
                                  onAddVocab: _navigateAndAddVocab,
                                  onVocabTapped: (vocab, idx) {
                                    if (profile != null) {
                                      _navigateAndAdjustVocab(vocab, idx, profile);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                bottomNavigationBar: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  child: CustomAdaptiveButton(
                    onPressed: widget.changeButton ? _onAddLesson : _onUpdateLesson,
                    width: double.infinity,
                    text: widget.changeButton ? "Thêm bài học" : 'Cập nhật bài học',
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _onListenCourseLesson(BuildContext context, CourseLessonState state,) {
    final loadingService = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();
    if (state.isLoading) {
      showAppLoading(context,
        riveAnimationPath: 'assets/rive_animations/multi_loading_state.riv',
        onInit: loadingService.init,);
      return;
    }
    if (dialogBloc.state.isDialogOpen) {
      context
          .pop();
    }
    if (state.failure != null) {
      loadingService.fireError();
      showAppDialog(context, title: 'Lỗi',
        content: state.failure!.err,
        type: DialogType.ok,
        confirmText: 'Đồng ý',);
      return;
    }
    if (state.success) {
      loadingService.fireCheck();
      showAppDialog(
        context,
        title: 'Thông báo',
        content: widget.changeButton ? 'Thêm bài học thành công' : 'Cập nhật bài học thành công',
        type: DialogType.ok,
        confirmText: 'Đồng ý',
        onConfirm: () {
          widget.changeButton ?  WidgetsBinding.instance.addPostFrameCallback((_) {
            context.pop(true);
          }) : WidgetsBinding.instance.addPostFrameCallback((_) {
            context.pop({
              'lessonId': widget.lessonId,
              'title': _lessonNameCon.text,
              'vocabs': _vocabs,
            });
          });
        },
      );
    }
  }
}
