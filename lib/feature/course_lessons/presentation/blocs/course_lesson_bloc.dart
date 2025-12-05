import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/entities/course_lesson_entity.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/usecase/add_new_course_lesson_usecase.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/usecase/get_all_course_lesson_usecase.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/usecase/get_detail_course_lesson_usecase.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/usecase/update_course_lesson_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../vocabulary/domain/entities/hanzi_entity.dart';

part 'course_lesson_event.dart';
part 'course_lesson_state.dart';
part 'course_lesson_bloc.freezed.dart';

class CourseLessonBloc extends Bloc<CourseLessonEvent, CourseLessonState> {
  final GetAllCourseLessonUsecase getAllCourseLessonUsecase;
  final AddNewCourseLessonUsecase addNewCourseLessonUsecase;
  final UpdateCourseLessonUsecase updateCourseLessonUsecase;
  final GetDetailCourseLessonUsecase getDetailCourseLessonUsecase;

  CourseLessonBloc({
    required this.getAllCourseLessonUsecase,
    required this.addNewCourseLessonUsecase,
    required this.updateCourseLessonUsecase,
    required this.getDetailCourseLessonUsecase,
  }) : super(const CourseLessonState()) {
    on<GetAllCourseLesson>(_onGetAllCourseLesson);
    on<AddNewCourseLesson>(_onAddNewCourseLesson);
    on<UpdateCourseLesson>(_onUpdateCourseLesson);
    on<GetDetailCourseLesson>(_onGetDetailCourseLesson);
  }

  void _handleResult<T>(
      Emitter<CourseLessonState> emit,
      Either<Failure, T> result, {
        T? Function(T)? onSuccess,
        bool setLoadingFalse = true,
      }) {
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (data) {
        final newState = onSuccess != null ? onSuccess(data) : data;
        emit(state.copyWith(
          isLoading: false,
          failure: null,
          success: data is bool ? data : state.success,
          courseLessonList: data is List<CourseLessonEntity>
              ? data
              : state.courseLessonList,
          detailCourseLesson: data is CourseLessonEntity
              ? data
              : state.detailCourseLesson,
        ));
      },
    );
  }

  Future<void> _onGetAllCourseLesson(
      GetAllCourseLesson event, Emitter<CourseLessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getAllCourseLessonUsecase.call(NoParam());
    _handleResult<List<CourseLessonEntity>>(emit, result);
  }

  Future<void> _onAddNewCourseLesson(
      AddNewCourseLesson event, Emitter<CourseLessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, success: false));
    final result = await addNewCourseLessonUsecase.call(
     AddNewCourseLessonParams( title: event.title,
       vocabularyIds: event.vocabularyIds,)
    );
    _handleResult<bool>(emit, result);
  }

  Future<void> _onUpdateCourseLesson(
      UpdateCourseLesson event, Emitter<CourseLessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, success: false));
    final result = await updateCourseLessonUsecase.call(
     UpdateCourseLessonParams(
       id: event.id,
       title: event.title,
       vocabularyIds: event.vocabularyIds,     )
    );
    _handleResult<bool>(emit, result);
  }

  Future<void> _onGetDetailCourseLesson(
      GetDetailCourseLesson event, Emitter<CourseLessonState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result =
    await getDetailCourseLessonUsecase.call(event.id);
    _handleResult<CourseLessonEntity>(emit, result);
  }
}
