import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/detail_class_completed.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/detail_lesson_page.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/edit_detail_class.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:go_router/go_router.dart';

import '../../feature/course_lessons/domain/entities/course_lesson_entity.dart';
import '../../feature/home/presentation/pages/add_list_lesson.dart';
import '../../feature/lesson/domain/entities/lesson_entity.dart';

class HomeRouters {
  HomeRouters._();

  static final GoRoute routers = GoRoute(
    path: '/home',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(HomePage(), state),
    routes: [
      GoRoute(
          path: 'detail-class',
          pageBuilder: (context, state) {
            final data = state.extra as Map<String, dynamic>?;
            final classId = data?['id'] as int? ?? 0;
            return buildPageWithSlideTransition(
              DetailClass(classId: classId),
              state,
            );
          },
          routes: [
            GoRoute(
              path: 'detail-class-edit',
              pageBuilder: (context, state) {
                final data = state.extra as Map<String, dynamic>?;
                final classId = data?['id'] as int? ?? 0;
                return buildPageWithSlideTransition(
                    EditDetailClass(classId: classId), state);
              },
            ),
            GoRoute(
              path: 'today-class',
              pageBuilder: (context, state) {
                final todayClass = state.extra as List<LessonSessionEntity>;
                return buildPageWithSlideTransition(
                    TodayClass(todayClasses: todayClass), state);
              },
            ),
            GoRoute(
              path: 'complete-class',
              pageBuilder: (context, state) {
                final completeClass = state.extra as List<LessonSessionEntity>;
                return buildPageWithSlideTransition(
                    CompleteClass(completeClasses: completeClass), state);
              },
            ),
            GoRoute(
              path: 'student-list',
              pageBuilder: (context, state) {
                final data = state.extra as Map<String, dynamic>?;
                final classId = data?['id'] as int? ?? 0;
                return buildPageWithSlideTransition(
                    StudentList(
                      classId: classId,
                    ),
                    state);
              },
            ),
            GoRoute(
              path: 'lesson',
              pageBuilder: (context, state) {
                final lesson = state.extra as LessonEntity;
                return buildPageWithSlideTransition(
                    LessonPage(lesson: lesson), state);
              },
            ),
            GoRoute(
              path: 'detail-lesson',
              pageBuilder: (context, state) {
                final data = state.extra as Map<String, dynamic>?;
                final lesson = data?['lesson'] as LessonEntity;
                final showSaveButton = data?['showSaveButton'] as bool? ?? true;
                return buildPageWithSlideTransition(
                  DetailLessonPage(
                    lessonId: lesson.id!,
                    showSaveButton: showSaveButton,
                  ),
                  state,
                );
              },
            ),
            GoRoute(
              path: "add-list-lesson",
              builder: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                final previouslySelected = extra?["selectedLessons"]
                as List<CourseLessonEntity>? ?? [];
                return AddListLesson(
                  previouslySelectedLessons: previouslySelected,
                );
              },
            ),
            GoRoute(
              path: 'add-lesson',
              pageBuilder: (context, state) {
                return buildPageWithSlideTransition(AddLesson(), state);
              },
            ),
            GoRoute(
              path: 'add-vocab',
              pageBuilder: (context, state) {
                return buildPageWithSlideTransition(AddVocab(), state);
              },
            ),
            GoRoute(
              path: 'vocab',
              pageBuilder: (context, state) {
                final vocab = state.extra as HanziEntity;
                return buildPageWithSlideTransition(
                    VocabAdjustment(vocab: vocab), state);
              },
            )
          ]),
      GoRoute(
        path: 'detail-class-completed',
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          final classId = data?['id'] as int? ?? 0;
          return buildPageWithSlideTransition(
              DetailClassCompleted(classId: classId), state);
        },
      ),
    ],
  );
}
