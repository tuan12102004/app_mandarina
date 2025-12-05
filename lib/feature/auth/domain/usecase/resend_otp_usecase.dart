import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../repos/auth_repisitory.dart';

class ResendOtpUsecase implements Usecase<bool,String>{
  final AuthRepository authRepository;
  ResendOtpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(String email) async {
    return await authRepository.resendOtp(email: email);
  }
}