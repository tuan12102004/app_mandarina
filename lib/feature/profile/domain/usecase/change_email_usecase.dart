import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../repos/profile_repository.dart';

class ChangeEmailUsecase implements Usecase<bool,String>{
  final ProfileRepository profileRepository;
  ChangeEmailUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call(String email) async {
    return await profileRepository.changeEmail(email: email);
  }
}