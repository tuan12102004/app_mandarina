import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/login_entities.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, LoginEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, bool>> sendOtp({
    required String email,
  });
  Future<Either<Failure,bool>> resendOtp({required String email});
  Future<Either<Failure, bool>> verifyOtp({
    required String email,
    required String otp,
  });


  Future<Either<Failure, bool>> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  });
}