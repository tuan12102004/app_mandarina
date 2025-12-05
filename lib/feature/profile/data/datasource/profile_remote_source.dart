import 'dart:io';
import 'package:app_madarin_3081_staff/common/models/api_res/api_res_model.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/data/models/profile_model.dart';

import '../../../../common/enums/dio_method.dart';

abstract class ProfileRemoteSource {
  Future<ProfileModel> getProfile();

  Future<bool> updateProfile({
    required File? avatar,
    required String? fullname,
    required String? phone,
    required String? education,
    required String? experience,
  });

  Future<bool> changeEmail({
    required String email,
  });
}

class ProfileRemoteSourceIml implements ProfileRemoteSource {
  final DioClient dioClient;

  ProfileRemoteSourceIml({required this.dioClient});

  @override
  Future<bool> changeEmail({required String email}) {
    // TODO: implement changeEmail
    throw UnimplementedError();
  }

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final res = await dioClient.request(
        ApiConsts.teachers,
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: 'Lỗi ${res.data['message']}');
      }
      final dataParsed = ApiResModel.fromJson(
        res.data,
            (json) => ProfileModel.fromJson(json as Map<String, dynamic>),
      );
      return dataParsed.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }


  @override
  Future<bool> updateProfile(
      {required File? avatar,
      required String? fullname,
      required String? phone,
      required String? education,
      required String? experience}) {
    // TODO: implement updateProfile
    throw UnimplementedError();
  }
}
