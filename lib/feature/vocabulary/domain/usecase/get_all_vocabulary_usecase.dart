import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/vocabulary_repository.dart';

class GetAllVocabularyParams {
  final String? search;
  final String? liushuCategory;
  final int? strokeMin;
  final int? strokeMax;

  const GetAllVocabularyParams({
    this.search,
    this.liushuCategory,
    this.strokeMin,
    this.strokeMax,
  });
}

class GetAllVocabularyUsecase
    implements Usecase<List<HanziEntity>, PaginatorParam<GetAllVocabularyParams>> {
  final VocabularyRepository vocabularyRepository;

  GetAllVocabularyUsecase({required this.vocabularyRepository});

  @override
  Future<Either<Failure, List<HanziEntity>>> call(
      PaginatorParam<GetAllVocabularyParams> param) async {
    return await vocabularyRepository.getAllVocabulary(
      page: param.page,
      limit: param.limit,
      liushuCategory: param.param!.liushuCategory,
      search: param.param!.search,
      strokeMin: param.param!.strokeMin,
      strokeMax: param.param!.strokeMax,
    );
  }
}
