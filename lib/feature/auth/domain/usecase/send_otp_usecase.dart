import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../repos/auth_repisitory.dart';

class SendOtpUsecase implements Usecase<bool,String>{
  final AuthRepository authRepository;
  SendOtpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(String email) async {
    return await authRepository.sendOtp(email: email);
  }
}