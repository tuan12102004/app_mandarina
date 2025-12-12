import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/class/detail_class_completed.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/lesson/detail_lesson_page.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/class/edit_detail_class.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/vocab/add_list_vocab.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/pages/vocab/detail_vocab.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:go_router/go_router.dart';
import '../../feature/course_lessons/domain/entities/course_lesson_entity.dart';
import '../../feature/home/presentation/pages/class/detail_class.dart';
import '../../feature/home/presentation/pages/lesson/add_list_lesson.dart';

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
                return buildPageWithSlideTransition(
                    const TodayClassPage(), state);
              },
            ),
            GoRoute(
              path: 'complete-class',
              pageBuilder: (context, state) {
                return buildPageWithSlideTransition(
                  const CompleteClassPage(),
                  state,
                );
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
                final lesson = state.extra as CourseLessonEntity;
                return buildPageWithSlideTransition(
                    LessonPage(lesson: lesson), state);
              },
            ),
            GoRoute(
              path: 'detail-lesson',
              name: 'detail-lesson',
              pageBuilder: (context, state) {
                final data = state.extra as Map<String, dynamic>?;
                final lesson = data?['lesson'] as CourseLessonEntity;
                final showSaveButton = data?['showSaveButton'] as bool? ?? true;
                final index = data?['index'] as int? ?? 0;
                final onRemoveLesson =
                    data?['onRemoveLesson'] as void Function(int)?;
                final onAddLesson = data?['onAddLesson'] as void Function(int)?;
                final changeButton = data?['changeButton'] as bool? ?? false;

                return buildPageWithSlideTransition(
                  DetailLessonPage(
                    onAddLesson: onAddLesson,
                    changeButton: changeButton,
                    lessonId: lesson.id!,
                    showButton: showSaveButton,
                    index: index,
                    onRemoveLesson: onRemoveLesson,
                  ),
                  state,
                );
              },
            ),
            GoRoute(
              path: "add-list-lesson",
              builder: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                final previouslySelected =
                    extra?["selectedLessons"] as List<CourseLessonEntity>? ??
                        [];
                return AddListLesson(
                  previouslySelectedLessons: previouslySelected,
                );
              },
            ),
            GoRoute(
              path: 'add-lesson',
              pageBuilder: (context, state) {
                final extra = state.extra as Map<String, dynamic>? ?? {};
                return buildPageWithSlideTransition(
                  AddLesson(
                    changeButton: extra['changeButton'] as bool? ?? true,
                    lessonId: extra['lessonId'] as int?,
                    initialTitle: extra['title'] as String?,
                    initialVocabs: extra['vocabs'] as List<HanziEntity>?,
                  ),
                  state,
                );
              },
            ),
            GoRoute(
              path: 'add-list-vocab',
              pageBuilder: (context, state) {
                final initialVocabs = state.extra as List<HanziEntity>? ?? [];
                return buildPageWithSlideTransition(
                  AddListVocabPage(
                    initialVocabs: initialVocabs,
                  ),
                  state,
                );
              },
            ),
            GoRoute(
              path: 'add-vocab',
              pageBuilder: (context, state) {
                return buildPageWithSlideTransition(AddVocab(), state);
              },
            ),
            GoRoute(
              path: 'detail-vocab',
              pageBuilder: (context, state) {
                final extra = state.extra as Map<String, dynamic>;
                return buildPageWithSlideTransition(
                  DetailVocab(
                    vocabId: extra['vocabId'] as int,
                    currentUser: extra['currentUser'] as ProfileEntity,
                  ),
                  state,
                );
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
