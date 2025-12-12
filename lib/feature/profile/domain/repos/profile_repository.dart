import 'dart:io';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/setting_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class ProfileRepository {
  Future<Either<Failure,ProfileEntity>> getProfile();
  Future<Either<Failure,bool>> updateProfile({
    required File? avatar,
    required String? fullname,
    required String? phone,
    required String? education,
    required String? experience,
});
  Future<Either<Failure,bool>> changeEmail({
    required String email,
  });
  Future<Either<Failure, bool>> verifyChangeEmailOtp({
    required String email,
    required String otp,
  });
  Future<Either<Failure, bool>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String passwordConfirm,
  });
  Future<Either<Failure,List<SettingEntity>>> getSetting();
}