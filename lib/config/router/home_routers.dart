import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:go_router/go_router.dart';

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
            final data = state.extra as Map<String, dynamic>;
            final detailClass = data['detailClass'] as ClassEntity;
            return buildPageWithSlideTransition(
                DetailClass(detailClass: detailClass), state);
          },
          routes: [
            GoRoute(
              path: 'today-class',
              pageBuilder: (context, state) {
                final todayClass = state.extra as List<ClassEntity>;
                return buildPageWithSlideTransition(
                    TodayClass(todayClasses: todayClass), state);
              },
            ),
            GoRoute(
              path: 'complete-class',
              pageBuilder: (context, state) {
                final completeClass = state.extra as List<ClassEntity>;
                return buildPageWithSlideTransition(
                    CompleteClass(completeClasses: completeClass), state);
              },
            ),
            GoRoute(
              path: 'student-list',
              pageBuilder: (context, state) {
                final data = state.extra as Map<String, dynamic>;

                final student = data['detailClass'] as ClassEntity;
                // final student = state.extra as StudentEntity;
                return buildPageWithSlideTransition(
                    StudentList(
                      schedule: student,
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
                final vocab = state.extra as VocabEntity;
                return buildPageWithSlideTransition(
                    VocabAdjustment(vocab: vocab), state);
              },
            )
          ]),
    ],
  );
}
