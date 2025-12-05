import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/login_entities.dart';

part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
sealed class LoginModel with _$LoginModel {
  const factory LoginModel({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String refreshToken,
  }) = _LoginModel;

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
}

extension LoginModelX on LoginModel {
  LoginEntity get toEntity =>
      LoginEntity(accessToken: accessToken, refreshToken: refreshToken);
}
