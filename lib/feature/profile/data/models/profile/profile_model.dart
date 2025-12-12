import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/profile_entity.dart';
part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
sealed class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    int? id,
    String? fullname,
    String? email,
    String? phone,
    String? address,
    String? avatar,
    DateTime? birthday,
    int? gender,
    String? education,
    String? experience,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}
extension ProfileModelX on ProfileModel {
  ProfileEntity get toEntity {
    return ProfileEntity(
      id: id,
      fullname: fullname,
      email: email,
      phone: phone,
      address: address,
      avatar: avatar,
      birthday: birthday,
      gender: gender,
      education: education,
      experience: experience,
    );
  }
}