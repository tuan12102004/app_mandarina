import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/profile_repository.dart';

class GetProfileUsecase implements Usecase<ProfileEntity,NoParam>{
  final ProfileRepository profileRepository;
  GetProfileUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, ProfileEntity>> call(NoParam param) async {
    return await profileRepository.getProfile();
   }
}