import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';

import '../entities/login_entities.dart';
import '../repos/auth_repisitory.dart';

class LoginParams {
  final String email;
  final String password;

  LoginParams({required this.email, required this.password});
}

class LoginUsecase implements Usecase<LoginEntity, LoginParams> {
  final AuthRepository authRepository;

  LoginUsecase({required this.authRepository});

  @override
  Future<Either<Failure, LoginEntity>> call(LoginParams param) async {
    return await authRepository.login(
        email: param.email, password: param.password);
  }
}
