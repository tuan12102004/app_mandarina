import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/usecase/get_all_course_lesson_usecase.dart';
import '../../../../course_lessons/domain/entities/course_lesson_entity.dart';

class AddListLesson extends StatefulWidget {
  final List<CourseLessonEntity> previouslySelectedLessons;

  const AddListLesson({super.key, this.previouslySelectedLessons = const []});

  @override
  State<AddListLesson> createState() => _AddListLessonState();
}

class _AddListLessonState extends State<AddListLesson> {
  late final PaginatorBloc<CourseLessonEntity, NoParam> _paginatorBloc;
  late final ScrollController _scrollController;
  List<bool> selectedList = [];
  final int _limit = 10;
  @override
  void initState() {
    super.initState();
    _paginatorBloc = sl<PaginatorBloc<CourseLessonEntity, NoParam>>();
    _scrollController = ScrollController();
    _initialLoad();
    _scrollController.addListener(_onScroll);
  }

  void _initialLoad() {
    _paginatorBloc.add(
      LoadInitial(usecase: sl<GetAllCourseLessonUsecase>(), limit: _limit),
    );
  }

  void _syncSelectedList(List<CourseLessonEntity> items) {
    // Tạo map từ id bài học cũ → trạng thái đã chọn
    final Map<int, bool> oldSelectedMap = {};
    for (int i = 0; i < selectedList.length && i < items.length; i++) {
      oldSelectedMap[items[i].id ?? 0] = selectedList[i];
    }
    // Cập nhật selectedList mới theo items mới
    selectedList = List.generate(items.length, (index) {
      final lesson = items[index];
      // Giữ trạng thái cũ nếu có
      if (oldSelectedMap.containsKey(lesson.id)) {
        return oldSelectedMap[lesson.id]!;
      }
      // Nếu bài có trong previouslySelectedLessons thì chọn
      return widget.previouslySelectedLessons.any((e) => e.id == lesson.id);
    });
  }



  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100) {
      _paginatorBloc.add(LoadMore(
        usecase: sl<GetAllCourseLessonUsecase>(),
        limit: _limit,
      ));
    }
  }

  void _toggleSelection(int index) async {
    if (selectedList[index]) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Xác nhận"),
          content: const Text("Bạn có chắc muốn bỏ bài học này?"),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Hủy")),
            TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Đồng ý")),
          ],
        ),
      );
      if (confirm != true) return;
    }

    setState(() {
      selectedList[index] = !selectedList[index];
    });
  }

  Future<void> _onRefresh() async {
    _paginatorBloc.add(
      LoadInitial(usecase: sl<GetAllCourseLessonUsecase>(), limit: _limit),
    );
    await Future.delayed(const Duration(milliseconds: 500)); // để UI show refresh
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _paginatorBloc,
      child: Scaffold(
        appBar: const CustomAppbar(title: Text('Thêm bài học')),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: BlocBuilder<PaginatorBloc<CourseLessonEntity, NoParam>,
              PaginatorState<CourseLessonEntity>>(
            bloc: _paginatorBloc,
            builder: (context, state) {
              final listLesson = state.items;

              if (listLesson.isNotEmpty) {
                _syncSelectedList(listLesson);
              }

              if (state.isLoading && listLesson.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (listLesson.isEmpty) {
                return const Center(child: Text("Không có bài học"));
              }

              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView.builder(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: listLesson.length + (state.isLoadMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= listLesson.length) {
                      return  Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0.h),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final lesson = listLesson[index];
                    final meanings = lesson.vocabularies
                        ?.map((e) => e.meaning ?? "")
                        .where((e) => e.isNotEmpty)
                        .join(", ");

                    return Card(
                      margin: EdgeInsets.only(bottom: 16.h),
                      elevation: 0,
                      color: selectedList[index]
                          ? Backgrounds.backgroundsBrand
                          : Backgrounds.backgroundsPrimary,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                            width: 1.w, color: Buttons.buttonsPrimaryFill),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 12.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title ?? "Chưa có",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w400),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    meanings?.isNotEmpty == true
                                        ? meanings!
                                        : "Chưa có",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(color: Texts.textsSecondary),
                                  ),
                                ),
                                CustomAdaptiveCheckbox(
                                  value: selectedList[index],
                                  onChanged: (_) => _toggleSelection(index),
                                  scale: 1,
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            CustomAdaptiveTapEffect(
                              onPressed: () {
                                final isSelected = selectedList[index];
                                context.push(
                                  '/home/detail-class/detail-lesson',
                                  extra: {
                                    'lesson': lesson,
                                    'showButton': isSelected,
                                    'changeButton': !isSelected,
                                    'index': index,
                                    'onAddLesson': (int idx) {
                                      setState(() {
                                        selectedList[idx] = true;
                                      });
                                    },
                                    'onRemoveLesson': (int idx) {
                                      setState(() {
                                        selectedList[idx] = false;
                                      });
                                    },
                                  },
                                );
                              },
                              child: Container(
                                height: 28.h,
                                width: 101.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40.r),
                                  color: Backgrounds.backgroundsTertiary,
                                ),
                                child: Center(
                                  child: Text(
                                    'Xem chi tiết',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                      color: Buttons.buttonsTertiaryLabel,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(bottom: 16.h, left: 16.w, right: 16.w, top: 16.h),
          child:BlocBuilder<PaginatorBloc<CourseLessonEntity, NoParam>,
              PaginatorState<CourseLessonEntity>>(
            bloc: _paginatorBloc,
            builder: (context, state) {
              // Đảm bảo selectedList cùng chiều dài với state.items
              if (selectedList.length != state.items.length) {
                final oldSelected = selectedList.toList();
                selectedList = List.generate(state.items.length, (index) {
                  if (index < oldSelected.length) return oldSelected[index];
                  final lesson = state.items[index];
                  return widget.previouslySelectedLessons.any((e) => e.id == lesson.id);
                });
              }

              return CustomAdaptiveButton(
                text: 'Thêm bài học (${selectedList.where((e) => e).length})',
                width: double.infinity,
                onPressed: selectedList.any((e) => e)
                    ? () {
                  final selectedLessons = [
                    for (int i = 0; i < state.items.length; i++)
                      if (selectedList[i]) state.items[i]
                  ];
                  Navigator.of(context).pop(selectedLessons);
                }
                    : null,
              );
            },
          )
        ),
          floatingActionButton: GestureDetector(
          onTap: () async {
            final result =
            await context.push<bool>('/home/detail-class/add-lesson');

            if (!mounted) return;

            if (result != null) {
              _paginatorBloc.add(LoadInitial(
                usecase: sl<GetAllCourseLessonUsecase>(),
                limit: _limit,
              ));

              // Tích bài mới vừa thêm
              setState(() {
                selectedList.add(true);
              });
            }
          },
          child: Container(
            height: 50.h,
            width: 50.w,
            margin: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Buttons.buttonsPlainLabel,
            ),
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
