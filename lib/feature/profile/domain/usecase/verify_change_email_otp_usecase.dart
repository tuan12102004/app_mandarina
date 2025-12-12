import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/profile_repository.dart';

class VerifyChangeEmailOtpParams {
  final String email;
  final String otp;
  VerifyChangeEmailOtpParams({required this.email, required this.otp});
}

class VerifyChangeEmailOtpUsecase
    implements Usecase<bool, VerifyChangeEmailOtpParams> {
  final ProfileRepository profileRepository;
  VerifyChangeEmailOtpUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call(VerifyChangeEmailOtpParams param) async {
    return await profileRepository.verifyChangeEmailOtp(
      email: param.email,
      otp: param.otp,
    );
  }
}