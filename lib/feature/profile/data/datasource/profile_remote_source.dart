import 'dart:io';
import 'package:app_madarin_3081_staff/common/models/api_res/api_res_model.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/data/models/profile/profile_model.dart';
import 'package:dio/dio.dart';
import '../../../../common/enums/dio_method.dart';
import '../models/setting/setting_model.dart';

abstract class ProfileRemoteSource {
  Future<ProfileModel> getProfile();

  Future<bool> updateProfile({
    required File? avatar,
    required String? fullname,
    required String? phone,
    required String? education,
    required String? experience,
  });

  Future<bool> changeEmail({required String email});

  Future<bool> verifyChangeEmailOtp({
    required String email,
    required String otp,
  });

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String passwordConfirm,
  });

  Future<List<SettingModel>> getSetting();
}

class ProfileRemoteSourceIml implements ProfileRemoteSource {
  final DioClient dioClient;

  ProfileRemoteSourceIml({required this.dioClient});

  @override
  Future<bool> changeEmail({required String email}) async {
    try {
      final res = await dioClient.request(
        ApiConsts.resendChangeEmailOtp,
        DioMethod.post,
        data: {
          "email": email,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: res.data['message']);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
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
            (json) => ProfileModel.fromJson(json as Map<String,dynamic>),
      );

      return dataParsed.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> updateProfile({
    required File? avatar,
    required String? fullname,
    required String? phone,
    required String? education,
    required String? experience,
  }) async {
    try {
      FormData formData = FormData();

      if (fullname != null) {
        formData.fields.add(MapEntry('fullname', fullname));
      }
      if (phone != null) {
        formData.fields.add(MapEntry('phone', phone));
      }
      if (education != null) {
        formData.fields.add(MapEntry('education', education));
      }
      if (experience != null) {
        formData.fields.add(MapEntry('experience', experience));
      }

      // ⬇⬇⬇ Upload avatar nếu có
      if (avatar != null) {
        formData.files.add(
          MapEntry(
            'avatar',
            await MultipartFile.fromFile(
              avatar.path,
              filename: avatar.path.split('/').last,
            ),
          ),
        );
      }

      final res = await dioClient.request(
        ApiConsts.teacherUpdate,
        DioMethod.post,
        data: formData,
      );

      if (res.statusCode != 200) {
        throw ServerException(
          err: '',
        );
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }


  @override
  Future<bool> verifyChangeEmailOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final res = await dioClient.request(
        ApiConsts.verifyChangeEmailOtp,
        DioMethod.post,
        data: {
          "email": email,
          "token_active_account": otp,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: res.data['message']);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String passwordConfirm,
  }) async {
    try {
      final res = await dioClient.request(
        ApiConsts.changePassword,
        DioMethod.post,
        data: {
          "old_password": oldPassword,
          "password": newPassword,
          "password_confirmation": passwordConfirm,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: res.data['message']);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<List<SettingModel>> getSetting() async {
    try {
      final res = await dioClient.request(
        ApiConsts.setting,
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: res.data['message']);
      }

      final parsed = ApiResModel<List<SettingModel>>.fromJson(
        res.data,
            (json) => (json as List<dynamic>)
            .map((e) => SettingModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

      final List<SettingModel> settings = parsed.data ?? [];

      return settings;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }
}
