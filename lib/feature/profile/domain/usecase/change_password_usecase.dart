import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/profile_repository.dart';

class ChangePasswordParams {
  final String oldPassword;
  final String newPassword;
  final String passwordConfirm;
  ChangePasswordParams({
    required this.oldPassword,
    required this.newPassword,
    required this.passwordConfirm,
  });
}

class ChangePasswordUsecase
    implements Usecase<bool, ChangePasswordParams> {
  final ProfileRepository profileRepository;
  ChangePasswordUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call(ChangePasswordParams param) async {
    return await profileRepository.changePassword(
      oldPassword: param.oldPassword,
      newPassword: param.newPassword,
      passwordConfirm: param.passwordConfirm,
    );
  }
}