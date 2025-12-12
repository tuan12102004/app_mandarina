import 'dart:io';

import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/profile/data/models/profile/profile_model.dart';
import 'package:app_madarin_3081_staff/feature/profile/data/models/setting/setting_model.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/setting_entity.dart';
import 'package:dartz/dartz.dart';

import '../../domain/repos/profile_repository.dart';
import '../datasource/profile_remote_source.dart';

class ProfileRepositoryIml implements ProfileRepository {
  final ProfileRemoteSource profileRemoteSource;

  ProfileRepositoryIml({required this.profileRemoteSource});

  @override
  Future<Either<Failure, ProfileEntity>> getProfile() async {
    try {
      final result = await profileRemoteSource.getProfile();
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateProfile({
    required File? avatar,
    required String? fullname,
    required String? phone,
    required String? education,
    required String? experience,
  }) async {
    try {
      final result = await profileRemoteSource.updateProfile(
        avatar: avatar,
        fullname: fullname,
        phone: phone,
        education: education,
        experience: experience,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
  @override
  Future<Either<Failure, bool>> changeEmail({
    required String email,
  }) async {
    try {
      final result = await profileRemoteSource.changeEmail(email: email);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyChangeEmailOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final result = await profileRemoteSource.verifyChangeEmailOtp(
        email: email,
        otp: otp,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String passwordConfirm,
  }) async {
    try {
      final result = await profileRemoteSource.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        passwordConfirm: passwordConfirm,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SettingEntity>>> getSetting() async {
    try {
      final result = await profileRemoteSource.getSetting();
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
