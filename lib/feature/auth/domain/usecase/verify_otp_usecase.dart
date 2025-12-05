import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../repos/auth_repisitory.dart';

class VerifyOtpParams {
  final String email;
  final String otp;

  VerifyOtpParams({required this.email, required this.otp});
}

class VerifyOtpUsecase implements Usecase<bool, VerifyOtpParams> {
  final AuthRepository authRepository;

  VerifyOtpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(VerifyOtpParams param) async {
    return await authRepository.verifyOtp(email: param.email, otp: param.otp);
  }
}
