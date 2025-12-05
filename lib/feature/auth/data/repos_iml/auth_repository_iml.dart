import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/auth/data/models/login_model.dart';
import 'package:app_madarin_3081_staff/feature/auth/domain/entities/login_entities.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repos/auth_repisitory.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryIml implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryIml({required this.authRemoteDatasource});

  @override
  Future<Either<Failure, bool>> forgotPass(
      {required String email,
      required String password,
      required String passwordConfirm}) async {
    try {
      final result = await authRemoteDatasource.forgotPass(
          email: email, password: password, passwordConfirm: passwordConfirm);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LoginEntity>> login(
      {required String email, required String password}) async {
    try {
      final result =
          await authRemoteDatasource.login(email: email, password: password);
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> sendOtp({required String email}) async {
    try {
      final result = await authRemoteDatasource.sendOtp(email: email);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyOtp(
      {required String email, required String otp}) async {
    try {
      final result =
          await authRemoteDatasource.verifyOtp(email: email, otp: otp);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> resendOtp({required String email}) async {
    try {
      final result = await authRemoteDatasource.resendOtp(email: email);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
