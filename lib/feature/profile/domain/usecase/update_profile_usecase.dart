

import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/profile_repository.dart';

class UpdateProfileParams {
  final File? avatar;
  final String? fullname;
  final String? phone;
  final String? education;
  final String? experience;
  UpdateProfileParams({
    required this. avatar,
    required this. fullname,
    required this. phone,
    required this. education,
    required this. experience,
});
}
class UpdateProfileUsecase implements Usecase<bool,UpdateProfileParams>{
  final ProfileRepository profileRepository;
  UpdateProfileUsecase({ required this.profileRepository});

  @override
  Future<Either<Failure,bool>> call(UpdateProfileParams param) async {
    return await profileRepository.updateProfile(
        avatar: param.avatar,
        fullname: param.fullname,
        phone: param.phone,
        education: param.education,
        experience: param.experience);
  }
}