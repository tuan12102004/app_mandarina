import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../course_lessons/domain/entities/course_lesson_entity.dart';
import '../../../course_lessons/presentation/blocs/course_lesson_bloc.dart';

class AddListLesson extends StatefulWidget {
  final List<CourseLessonEntity> previouslySelectedLessons;

  const AddListLesson({super.key, this.previouslySelectedLessons = const []});

  @override
  State<AddListLesson> createState() => _AddListLessonState();
}

class _AddListLessonState extends State<AddListLesson> {
  late final CourseLessonBloc _courseLessonBloc;
  List<bool> selectedList = [];

  @override
  void initState() {
    super.initState();
    _courseLessonBloc = sl<CourseLessonBloc>();
    _courseLessonBloc.add(const GetAllCourseLesson());
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
        appBar: const CustomAppbar(title: Text('Thêm bài học',)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: BlocBuilder<CourseLessonBloc, CourseLessonState>(
            bloc: _courseLessonBloc,
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              final listLesson = state.courseLessonList;

              if (selectedList.length != listLesson.length) {
                selectedList = List.generate(listLesson.length, (index) {
                  final lesson = listLesson[index];
                  return widget.previouslySelectedLessons.any((e) => e.id == lesson.id);
                });
              }

              if (listLesson.isEmpty) {
                return const Center(child: Text("Không có bài học"));
              }

              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: listLesson.length,
                itemBuilder: (context, index) {
                  final lesson = listLesson[index];
                  final meanings = lesson.vocabularies
                      ?.map((e) => e.meaning ?? "")
                      .where((e) => e.isNotEmpty)
                      .join(", ");
                  return Card(
                    margin: EdgeInsets.only(bottom: 16.h),
                    elevation: 0,
                    color: selectedList[index] ? Backgrounds.backgroundsBrand : Backgrounds.backgroundsPrimary,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1.w, color: Buttons.buttonsPrimaryFill),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 12.h),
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
                              Text(
                                meanings?.isNotEmpty == true ? meanings! : "Chưa có",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(color: Texts.textsSecondary),
                              ),
                              CustomAdaptiveCheckbox(
                                value: selectedList[index],
                                onChanged: (val) async {
                                  if (val == false && selectedList[index]) {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text("Xác nhận"),
                                        content: const Text("Bạn có chắc muốn bỏ bài học này?"),
                                        actions: [
                                          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Hủy")),
                                          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Đồng ý")),
                                        ],
                                      ),
                                    );
                                    if (confirm != true) return;
                                  }
                                  setState(() {
                                    selectedList[index] = val ?? false;
                                  });
                                },
                                scale: 1,
                              ),
                            ],
                          ),
                          CustomAdaptiveTapEffect(
                            onPressed: () {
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
              );
            },
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(
              color: Miscellaneous.miscellaneousGeneralsBorder,
              width: 0.6.w
            ))
          ),
          padding: EdgeInsets.only(bottom: 16.h, left: 16.w , right: 16.w, top: 32),
          child: CustomAdaptiveButton(
            text: 'Thêm bài học (${selectedList.where((e) => e).length})',
            width: 361.w,
            onPressed: () {
              final listLesson = _courseLessonBloc.state.courseLessonList;
              final selectedLessons = [
                for (int i = 0; i < listLesson.length; i++)
                  if (selectedList[i]) listLesson[i]
              ];
              Navigator.of(context).pop(selectedLessons);
            },
          ),
        ),
        floatingActionButton: GestureDetector(
          onTap: () {
            context.push('/home/detail-class/add-lesson');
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

