import '../../../profile/domain/entities/profile_entity.dart';
import 'hanzi_entity.dart';

class DetailVocabArgs {
  final HanziEntity vocabItem;
  final ProfileEntity currentUser;

  DetailVocabArgs({
    required this.vocabItem,
    required this.currentUser,
  });
}
