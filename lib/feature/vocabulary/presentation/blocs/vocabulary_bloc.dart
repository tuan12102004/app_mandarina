import 'dart:io';

import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/usecase/add_new_vocabulary_usecase.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/usecase/get_detail_vocabulary_usecase.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/usecase/update_vocabulary_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/blocs/dialog_observer/dialog_observer_bloc.dart';
import '../../../../common/enums/dialog_type.dart';

part 'vocabulary_event.dart';
part 'vocabulary_state.dart';
part 'vocabulary_bloc.freezed.dart';

class VocabularyBloc extends Bloc<VocabularyEvent, VocabularyState> {
  final AddNewVocabularyUsecase addNewVocabularyUsecase;
  final UpdateVocabularyUsecase updateVocabularyUsecase;
  final GetDetailVocabularyUsecase getDetailVocabularyUsecase;

  VocabularyBloc({
    required this.addNewVocabularyUsecase,
    required this.updateVocabularyUsecase,
    required this.getDetailVocabularyUsecase,
  }) : super(const VocabularyState()) {
    on<AddNewVocabulary>(_onAddNewVocabulary);
    on<UpdateVocabulary>(_onUpdateVocabulary);
    on<GetDetailVocabulary>(_onGetDetailVocabulary);
  }

  void _handleResult<T>(
      Emitter<VocabularyState> emit,
      Either<Failure, T> result,
      ) {
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (data) {
        emit(state.copyWith(
          isLoading: false,
          failure: null,
          success: data is bool ? data : state.success,
          detailVocabulary: data is HanziEntity ? data : state.detailVocabulary,
        ));
      },
    );
  }

  Future<void> _onAddNewVocabulary(
      AddNewVocabulary event, Emitter<VocabularyState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, success: false));
    final result = await addNewVocabularyUsecase.call(
      AddNewVocabularyParams(
        image: event.image,
        pinyin: event.pinyin,
        liushuCategory: event.liushuCategory,
        radical: event.radical,
        strokeCount: event.strokeCount,
        meaning: event.meaning,
      ),
    );
    _handleResult<bool>(emit, result);
  }

  Future<void> _onUpdateVocabulary(
      UpdateVocabulary event, Emitter<VocabularyState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null, success: false));
    final result = await updateVocabularyUsecase.call(
      UpdateVocabularyParams(
        id: event.id,
        image: event.image,
        pinyin: event.pinyin,
        oldImage: event.oldImage,
        liushuCategory: event.liushuCategory,
        radical: event.radical,
        strokeCount: event.strokeCount,
        meaning: event.meaning,
      ),
    );
    _handleResult<bool>(emit, result);
  }

  Future<void> _onGetDetailVocabulary(
      GetDetailVocabulary event, Emitter<VocabularyState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getDetailVocabularyUsecase.call(event.id);
    _handleResult<HanziEntity>(emit, result);
  }
}
