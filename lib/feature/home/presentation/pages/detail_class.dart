import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/lesson_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/today_class_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/detail_class/lesson_list.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/detail_class/schedule_card.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/luc_thu.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DetailClass extends StatefulWidget {
  final TodayClassEntity detailClass;
  const DetailClass({super.key, required this.detailClass});

  @override
  State<DetailClass> createState() => _DetailClassState();
}

class _DetailClassState extends State<DetailClass> {
  final _noteNode = FocusNode();
  final _noteCon = TextEditingController();
  List<LessonEntity> _lessons = [];
  List<VocabEntity> vocab = List.generate(
    10,
    (index) => VocabEntity(
      id: index,
      pinyin: 'bàn',
      meaning: 'Bạn',
      radical: 'Lực',
      strokeCount: 4,
      formationMethod: LucThu.hinhThanh,
      characterImageUrl: Assets.images.pinyin.path,
    ),
  );
  @override
  void initState() {
    super.initState();
    _loadFakeLessons();
  }

  void _loadFakeLessons() {
    setState(() {
      _lessons = [
        LessonEntity(id: 1, name: 'Bài 1: Chào hỏi', vocabs: vocab),
        LessonEntity(
            id: 2, name: 'Bài 2: Giao tiếp trong công việc', vocabs: vocab),
      ];
    });

    // setState(() { _lessons = []; });
  }

  @override
  void dispose() {
    _noteNode.dispose();
    _noteCon.dispose();
    super.dispose();
  }

  void _navigateAndAddLesson() async {
    final newLesson = await context.push('/home/detail-class/add-lesson');

    if (newLesson != null && newLesson is LessonEntity) {
      setState(() {
        _lessons.add(newLesson);
      });
    }
  }

  void _navigateAndEditLesson(LessonEntity lessonToEdit, int index) async {
    final updatedLesson =
        await context.push('/home/detail-class/lesson', extra: lessonToEdit);

    if (updatedLesson != null && updatedLesson is LessonEntity) {
      setState(() {
        _lessons[index] = updatedLesson;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            "Chi tiết lớp phụ trách",
          ),
        ),
        body: SafeArea(
            child: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
              child: Column(
                spacing: 32.h,
                children: [
                  Column(
                    spacing: 16.h,
                    children: [
                      // img
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.asset(
                          Assets.images.detailImg.path,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      CustomListTile(
                        verticalTitleGap: 6.h,
                        title: Text('Mã lớp: ${widget.detailClass.classCode}',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                )),
                        subtitle: Row(
                          spacing: 8.w,
                          children: [
                            Icon(
                              Icons.people_alt_outlined,
                              size: 20,
                            ),
                            Text('${widget.detailClass.studentCount} học sinh',
                                style: Theme.of(context).textTheme.bodyLarge),
                          ],
                        ),
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.detailClass.status.status,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: StateColors.stateColorsInfo),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ScheduleCard(scheduleCard: widget.detailClass),
                  Column(
                    spacing: 16.h,
                    children: [
                      SectionHeader(
                        title: 'Điểm danh học sinh',
                      ),
                      CustomAdaptiveButton(
                        spaceBetween: true,
                        width: double.infinity,
                        onPressed: () {
                          context
                              .push('/home/detail-class/student-list', extra: {
                            'detailClass': widget.detailClass,
                          });
                        },
                        text: "Danh sách học sinh",
                        textColor: Texts.textsPrimary,
                        backgroundColor: Backgrounds.backgroundsBrand,
                        suffixWidget: Icon(
                          Icons.arrow_forward_ios,
                          size: 24.sp,
                          color: Texts.textsPrimary,
                        ),
                      )
                    ],
                  ),
                  Column(
                    spacing: 16.h,
                    children: [
                      Column(
                        spacing: 16.h,
                        children: [
                          SectionHeader(
                            title: 'Danh sách bài học',
                          ),
                          LessonList(
                            lessons: _lessons,
                            onLessonTapped: _navigateAndEditLesson,
                            onAddLesson: _navigateAndAddLesson,
                          ),
                        ],
                      ),
                      Column(
                        spacing: 12.h,
                        children: [
                          SectionHeader(
                            title: 'Nội dung buổi học',
                          ),
                          CustomAdaptiveButton(
                            onPressed: () {},
                            text: 'doc123456.doc',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge!
                                .copyWith(
                                    color: Texts.textsPrimary,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w600),
                            suffixWidget: Icon(
                              Icons.link,
                              color: Texts.textsBrand,
                              size: 24.sp,
                            ),
                            spaceBetween: true,
                            borderColor: Buttons.buttonsSecondaryFill,
                            backgroundColor: AppColors.transparent,
                          )
                        ],
                      ),
                      Column(
                        spacing: 12.h,
                        children: [
                          SectionHeader(
                            title: 'Video',
                          ),
                          CustomAdaptiveButton(
                            onPressed: () {},
                            text: 'doc123456.doc',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge!
                                .copyWith(
                                    color: Texts.textsPrimary,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w600),
                            suffixWidget: Icon(
                              Icons.link,
                              color: Texts.textsBrand,
                              size: 24.sp,
                            ),
                            spaceBetween: true,
                            borderColor: Buttons.buttonsSecondaryFill,
                            backgroundColor: AppColors.transparent,
                          )
                        ],
                      ),
                      Column(
                        spacing: 12.h,
                        children: [
                          SectionHeader(
                            title: 'Ghi chú',
                          ),
                          CustomInputField(
                            focusNode: _noteNode,
                            controller: _noteCon,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.text,
                            onEditingComplete: () =>
                                FocusScope.of(context).requestFocus(_noteNode),
                            hintText: 'Ghi chú ở đây',
                            hintStyle: Theme.of(context).textTheme.labelLarge,
                            maxLines: null,
                            minLines: 3,
                          ),
                        ],
                      )
                    ],
                  )
                ],
              )),
        )),
      ),
    );
  }
}
