import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/domain/repos/auth_repisitory.dart';
import 'package:dartz/dartz.dart';

class ForgotPassParams {
  final String email;
  final String password;
  final String passwordConfirm;

  ForgotPassParams({
    required this.email,
    required this.password,
    required this.passwordConfirm,
  });
}

class ForgotPassUsecase implements Usecase<bool, ForgotPassParams> {
  final AuthRepository authRepository;

  ForgotPassUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(ForgotPassParams param) async {
    return authRepository.forgotPass(
        email: param.email,
        password: param.password,
        passwordConfirm: param.passwordConfirm);
  }
}
