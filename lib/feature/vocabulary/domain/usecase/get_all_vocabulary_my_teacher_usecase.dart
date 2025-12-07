import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/vocabulary_repository.dart';

class GetAllVocabularyMyTeacherParams {
  final String? liushuCategory;
  final String? search;
  final int? strokeMin;
  final int? strokeMax;

  GetAllVocabularyMyTeacherParams({
    required this.liushuCategory,
    required this.search,
    required this.strokeMin,
    required this.strokeMax,
  });
}

class GetAllVocabularyMyTeacherUsecase
    implements Usecase<List<HanziEntity>, PaginatorParam<GetAllVocabularyMyTeacherParams>> {
  final VocabularyRepository vocabularyRepository;

  GetAllVocabularyMyTeacherUsecase({required this.vocabularyRepository});

  @override
  Future<Either<Failure, List<HanziEntity>>> call(
  PaginatorParam<GetAllVocabularyMyTeacherParams> param) async {
    return await vocabularyRepository.getAllVocabularyMyTeacher(
      page: param.page,
      limit: param.limit,
      liushuCategory: param.param!.liushuCategory,
      search: param.param!.search,
      strokeMin: param.param!.strokeMin,
      strokeMax: param.param!.strokeMax,
    );
  }
}
