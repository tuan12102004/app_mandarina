import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/setting_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/profile_repository.dart';

class GetSettingUsecase implements Usecase<List<SettingEntity>,NoParam>{
  final ProfileRepository profileRepository;
  GetSettingUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, List<SettingEntity>>> call(NoParam param) async {
    return await profileRepository.getSetting();
  }
}