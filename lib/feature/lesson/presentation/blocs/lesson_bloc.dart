import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/attendance_student_entity.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/entities/lesson_session_entity.dart';
import '../../domain/entities/dashboard_pending_entity.dart';
import '../../domain/usecase/get_all_class_my_date_usecase.dart';
import '../../domain/usecase/get_all_student_usecase.dart';
import '../../domain/usecase/get_detail_lesson_usecase.dart';
import '../../domain/usecase/get_weekly_classroom_stats_usecase.dart';
import '../../domain/usecase/save_student_attendance_usecase.dart';
import '../../domain/usecase/update_class_lesson_usecase.dart';
import '../../domain/usecase/update_class_status_usecase.dart';

part 'lesson_event.dart';
part 'lesson_state.dart';
part 'lesson_bloc.freezed.dart';

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  final UpdateClassLessonUsecase updateLessonUsecase;
  final GetAllClassMyDateUsecase getAllClassMyDateUsecase;
  final GetDetailLessonUsecase getDetailLessonUsecase;
  final GetWeeklyClassroomStatsUsecase getWeeklyClassroomStatsUsecase;
  final SaveStudentAttendanceUsecase saveStudentAttendanceUsecase;
  final UpdateClassStatusUsecase updateClassStatusUsecase;
  final GetAllStudentUsecase getAllStudentUsecase;
  LessonBloc({
    required this.updateClassStatusUsecase,
    required this.updateLessonUsecase,
    required this.getAllStudentUsecase,
    required this.getAllClassMyDateUsecase,
    required this.getDetailLessonUsecase,
    required this.getWeeklyClassroomStatsUsecase,
    required this.saveStudentAttendanceUsecase,
  }) : super(const LessonState()) {
    on<GetTodayClass>(_onGetTodayClass);
    on<GetAllCompletedClass>(_onGetAllCompletedClass);
    on<UpdateLesson>(_onUpdateLesson);
    on<GetDetailLesson>(_onGetDetailLesson);
    on<GetWeeklyClassroomStats>(_onGetWeeklyClassroomStats);
    on<SaveAttendance>(_onSaveAttendance);
    on<UpdateClassStatus>(_onUpdateClassStatus);
    on<GetAllStudent>(_onGetAllStudent);
  }
  Future<void> _onGetAllStudent(
      GetAllStudent event, Emitter<LessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getAllStudentUsecase.call(
      GetAllStudentParams(status: event.status, search: event.search, id: event.id),
    );

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (students) => emit(state.copyWith(
        isLoading: false,
        student: students,
      )),
    );
  }
  Future<void> _onUpdateClassStatus(
      UpdateClassStatus event, Emitter<LessonState> emit) async {
    emit(state.copyWith(updateClassStatusSuccess: false, failure: null));

    final params = UpdateClassStatusParams(
      lessonId: event.lessonId,
      status: event.status,
    );

    final result = await updateClassStatusUsecase(params);

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (success) => emit(state.copyWith(isLoading: false, updateClassStatusSuccess: success)),
    );
  }
  Future<void> _onSaveAttendance(
      SaveAttendance event, Emitter<LessonState> emit) async {
    emit(state.copyWith(saveAttendanceSuccess: false, failure: null));

    final result = await saveStudentAttendanceUsecase.call(
      SaveStudentAttendanceParams(
        id: event.classId,
        students: event.students,
      ),
    );

    result.fold(
          (failure) => emit(state.copyWith(
        isLoading: false,
        failure: failure,
        saveAttendanceSuccess: false,
      )),
          (_) {
        // Update trực tiếp danh sách student trong state
        final updatedStudents = state.student.map((s) {
          final match = event.students.firstWhere(
                (e) => e.id == s.id,
            orElse: () => s,
          );
          return s.id == match.id ? match : s;
        }).toList();

        emit(state.copyWith(
          isLoading: false,
          student: updatedStudents,
          saveAttendanceSuccess: true,
        ));
      },
    );
  }
  Future<void> _onGetTodayClass(GetTodayClass event, Emitter<LessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getAllClassMyDateUsecase.call(GetAllClassMyDateParams(date: event.date));

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (sessions) {
        final today = sessions.where((e) => e.status == "pending").toList();
        emit(state.copyWith(isLoading: false, todayClassList: today));
      },
    );
  }

  Future<void> _onGetAllCompletedClass(
      GetAllCompletedClass event, Emitter<LessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getAllClassMyDateUsecase.call(GetAllClassMyDateParams());

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (sessions) {
        final completed = sessions.where((e) => e.status == "completed").toList();
        emit(state.copyWith(
          completedClassList: completed,
          isLoading: false,
        ));
      },
    );
  }


  Future<void> _onUpdateLesson(UpdateLesson event, Emitter<LessonState> emit) async {
    emit(state.copyWith(updateClassSuccess: false, failure: null));
      final result = await updateLessonUsecase.call(UpdateClassLessonParams(
        id: event.lessonId,
        exerciseFileName: event.exerciseFileName,
        videoFileName: event.videoFileName,
        note: event.note,
        lessonIds: event.lessonIds,
      ));

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure, updateClassSuccess: false)),
          (_) => emit(state.copyWith(isLoading: false, updateClassSuccess: true)),
    );
  }

  Future<void> _onGetDetailLesson(GetDetailLesson event, Emitter<LessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getDetailLessonUsecase.call(event.id);

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (lesson) => emit(state.copyWith(isLoading: false, lessonSessionEntity: lesson)),
    );
  }

  Future<void> _onGetWeeklyClassroomStats(GetWeeklyClassroomStats event, Emitter<LessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getWeeklyClassroomStatsUsecase.call(NoParam());

    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (dashboard) => emit(state.copyWith(isLoading: false, dashboardPendingEntity: dashboard)),
    );
  }
}
