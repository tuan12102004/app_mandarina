import 'dart:io';

import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/profile/data/models/profile_model.dart';

import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';

import 'package:dartz/dartz.dart';

import '../../domain/repos/profile_repository.dart';
import '../datasource/profile_remote_source.dart';

class ProfileRepositoryIml implements ProfileRepository {
  final ProfileRemoteSource profileRemoteSource;

  ProfileRepositoryIml({required this.profileRemoteSource});

  @override
  Future<Either<Failure, bool>> changeEmail({required String email}) {
    // TODO: implement changeEmail
    throw UnimplementedError();
  }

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
  Future<Either<Failure, bool>> updateProfile(
      {required File? avatar,
      required String? fullname,
      required String? phone,
      required String? education,
      required String? experience}) {
    // TODO: implement updateProfile
    throw UnimplementedError();
  }
}
