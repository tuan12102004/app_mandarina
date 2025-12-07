import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/vocabulary_repository.dart';


class GetDetailVocabularyUsecase
    implements Usecase<HanziEntity, int> {
  final VocabularyRepository vocabularyRepository;

  GetDetailVocabularyUsecase({required this.vocabularyRepository});

  @override
  Future<Either<Failure, HanziEntity>> call(
      int id) async {
    return await vocabularyRepository.getDetailVocabulary(id: id);
  }
}
