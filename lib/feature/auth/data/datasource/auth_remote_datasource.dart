import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/data/models/login_model.dart';

abstract interface class AuthRemoteDatasource {
  Future<LoginModel> login({
    required String email,
    required String password,
  });

  Future<bool> sendOtp({
    required String email,
  });

  Future<bool> resendOtp({
    required String email,
  });

  Future<bool> verifyOtp({
    required String email,
    required String otp,
  });

  Future<bool> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  });
}

class AuthRemoteDatasourceIml implements AuthRemoteDatasource {
  final DioClient dioClient;

  AuthRemoteDatasourceIml({required this.dioClient});

  @override
  Future<bool> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    try {
      final res = await dioClient.request(
        ApiConsts.updatePassword,
        DioMethod.post,
        data: {
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirm,
        },
      );
      final status = res.data?['status'] as int?;
      final message = res.data?['message'] as String? ?? 'Server error';
      if (status == 200) {
        return true; // Thành công
      } else {
        throw ServerException(err: message);
      }
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }


  @override
  Future<LoginModel> login(
      {required String email, required String password}) async {
    try {
      final res =
          await dioClient.request(ApiConsts.login, DioMethod.post, data: {
        'email': email,
        'password': password,
      });
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final dataParSer = LoginModel.fromJson(res.data);
      return dataParSer;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }

  @override
  Future<bool> sendOtp({required String email}) async {
    try {
      final res = await dioClient.request(
          ApiConsts.forgotPassword, DioMethod.post,
          data: {'email': email});
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final data = res.data['data'];
      return data is bool ? data : false;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }

  @override
  Future<bool> verifyOtp({required String email, required String otp}) async {
    try {
      final res = await dioClient.request(
        ApiConsts.verifyOtp,
        DioMethod.post,
        data: {
          'email': email,
          'token_active_account': otp,
        },
      );

      final status = res.data['status'] as int?;
      final message = res.data['message'] as String? ?? '';

      if (status == 200) {
        return true; // OTP hợp lệ
      } else {
        throw ServerException(err: message); // OTP sai hoặc lỗi khác
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> resendOtp({required String email}) async {
    try {
      final res = await dioClient
          .request(ApiConsts.resendOtp, DioMethod.post, data: {'email': email});
      if (res.statusCode != 200) {
        throw ServerException(err: 'Lỗi ${res.data['message']}');
      }
      final data = res.data['data'];
      return data is bool ? data : false;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }
}
