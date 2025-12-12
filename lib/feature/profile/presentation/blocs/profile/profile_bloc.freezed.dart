// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent()';
  }
}

/// @nodoc
class $ProfileEventCopyWith<$Res> {
  $ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetProfile value)? getProfile,
    TResult Function(UpdateProfile value)? updateProfile,
    TResult Function(ChangeEmail value)? changeEmail,
    TResult Function(VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult Function(ChangePassword value)? changePassword,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile() when getProfile != null:
        return getProfile(_that);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that);
      case ChangeEmail() when changeEmail != null:
        return changeEmail(_that);
      case VerifyChangeEmailOtp() when verifyChangeEmailOtp != null:
        return verifyChangeEmailOtp(_that);
      case ChangePassword() when changePassword != null:
        return changePassword(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetProfile value) getProfile,
    required TResult Function(UpdateProfile value) updateProfile,
    required TResult Function(ChangeEmail value) changeEmail,
    required TResult Function(VerifyChangeEmailOtp value) verifyChangeEmailOtp,
    required TResult Function(ChangePassword value) changePassword,
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile():
        return getProfile(_that);
      case UpdateProfile():
        return updateProfile(_that);
      case ChangeEmail():
        return changeEmail(_that);
      case VerifyChangeEmailOtp():
        return verifyChangeEmailOtp(_that);
      case ChangePassword():
        return changePassword(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetProfile value)? getProfile,
    TResult? Function(UpdateProfile value)? updateProfile,
    TResult? Function(ChangeEmail value)? changeEmail,
    TResult? Function(VerifyChangeEmailOtp value)? verifyChangeEmailOtp,
    TResult? Function(ChangePassword value)? changePassword,
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile() when getProfile != null:
        return getProfile(_that);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that);
      case ChangeEmail() when changeEmail != null:
        return changeEmail(_that);
      case VerifyChangeEmailOtp() when verifyChangeEmailOtp != null:
        return verifyChangeEmailOtp(_that);
      case ChangePassword() when changePassword != null:
        return changePassword(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getProfile,
    TResult Function(File? avatar, String? oldAvatar, String? fullname,
            String? phone, String? education, String? experience)?
        updateProfile,
    TResult Function(String email)? changeEmail,
    TResult Function(String email, String otp)? verifyChangeEmailOtp,
    TResult Function(
            String oldPassword, String newPassword, String passwordConfirm)?
        changePassword,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile() when getProfile != null:
        return getProfile();
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that.avatar, _that.oldAvatar, _that.fullname,
            _that.phone, _that.education, _that.experience);
      case ChangeEmail() when changeEmail != null:
        return changeEmail(_that.email);
      case VerifyChangeEmailOtp() when verifyChangeEmailOtp != null:
        return verifyChangeEmailOtp(_that.email, _that.otp);
      case ChangePassword() when changePassword != null:
        return changePassword(
            _that.oldPassword, _that.newPassword, _that.passwordConfirm);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getProfile,
    required TResult Function(File? avatar, String? oldAvatar, String? fullname,
            String? phone, String? education, String? experience)
        updateProfile,
    required TResult Function(String email) changeEmail,
    required TResult Function(String email, String otp) verifyChangeEmailOtp,
    required TResult Function(
            String oldPassword, String newPassword, String passwordConfirm)
        changePassword,
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile():
        return getProfile();
      case UpdateProfile():
        return updateProfile(_that.avatar, _that.oldAvatar, _that.fullname,
            _that.phone, _that.education, _that.experience);
      case ChangeEmail():
        return changeEmail(_that.email);
      case VerifyChangeEmailOtp():
        return verifyChangeEmailOtp(_that.email, _that.otp);
      case ChangePassword():
        return changePassword(
            _that.oldPassword, _that.newPassword, _that.passwordConfirm);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getProfile,
    TResult? Function(File? avatar, String? oldAvatar, String? fullname,
            String? phone, String? education, String? experience)?
        updateProfile,
    TResult? Function(String email)? changeEmail,
    TResult? Function(String email, String otp)? verifyChangeEmailOtp,
    TResult? Function(
            String oldPassword, String newPassword, String passwordConfirm)?
        changePassword,
  }) {
    final _that = this;
    switch (_that) {
      case GetProfile() when getProfile != null:
        return getProfile();
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that.avatar, _that.oldAvatar, _that.fullname,
            _that.phone, _that.education, _that.experience);
      case ChangeEmail() when changeEmail != null:
        return changeEmail(_that.email);
      case VerifyChangeEmailOtp() when verifyChangeEmailOtp != null:
        return verifyChangeEmailOtp(_that.email, _that.otp);
      case ChangePassword() when changePassword != null:
        return changePassword(
            _that.oldPassword, _that.newPassword, _that.passwordConfirm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetProfile implements ProfileEvent {
  const GetProfile();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetProfile);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent.getProfile()';
  }
}

/// @nodoc

class UpdateProfile implements ProfileEvent {
  const UpdateProfile(
      {this.avatar,
      this.oldAvatar,
      this.fullname,
      this.phone,
      this.education,
      this.experience});

  final File? avatar;
  final String? oldAvatar;
  final String? fullname;
  final String? phone;
  final String? education;
  final String? experience;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateProfileCopyWith<UpdateProfile> get copyWith =>
      _$UpdateProfileCopyWithImpl<UpdateProfile>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateProfile &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.oldAvatar, oldAvatar) ||
                other.oldAvatar == oldAvatar) &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.experience, experience) ||
                other.experience == experience));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, avatar, oldAvatar, fullname, phone, education, experience);

  @override
  String toString() {
    return 'ProfileEvent.updateProfile(avatar: $avatar, oldAvatar: $oldAvatar, fullname: $fullname, phone: $phone, education: $education, experience: $experience)';
  }
}

/// @nodoc
abstract mixin class $UpdateProfileCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory $UpdateProfileCopyWith(
          UpdateProfile value, $Res Function(UpdateProfile) _then) =
      _$UpdateProfileCopyWithImpl;
  @useResult
  $Res call(
      {File? avatar,
      String? oldAvatar,
      String? fullname,
      String? phone,
      String? education,
      String? experience});
}

/// @nodoc
class _$UpdateProfileCopyWithImpl<$Res>
    implements $UpdateProfileCopyWith<$Res> {
  _$UpdateProfileCopyWithImpl(this._self, this._then);

  final UpdateProfile _self;
  final $Res Function(UpdateProfile) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? avatar = freezed,
    Object? oldAvatar = freezed,
    Object? fullname = freezed,
    Object? phone = freezed,
    Object? education = freezed,
    Object? experience = freezed,
  }) {
    return _then(UpdateProfile(
      avatar: freezed == avatar
          ? _self.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as File?,
      oldAvatar: freezed == oldAvatar
          ? _self.oldAvatar
          : oldAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      fullname: freezed == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      education: freezed == education
          ? _self.education
          : education // ignore: cast_nullable_to_non_nullable
              as String?,
      experience: freezed == experience
          ? _self.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ChangeEmail implements ProfileEvent {
  const ChangeEmail({required this.email});

  final String email;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChangeEmailCopyWith<ChangeEmail> get copyWith =>
      _$ChangeEmailCopyWithImpl<ChangeEmail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChangeEmail &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'ProfileEvent.changeEmail(email: $email)';
  }
}

/// @nodoc
abstract mixin class $ChangeEmailCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory $ChangeEmailCopyWith(
          ChangeEmail value, $Res Function(ChangeEmail) _then) =
      _$ChangeEmailCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$ChangeEmailCopyWithImpl<$Res> implements $ChangeEmailCopyWith<$Res> {
  _$ChangeEmailCopyWithImpl(this._self, this._then);

  final ChangeEmail _self;
  final $Res Function(ChangeEmail) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(ChangeEmail(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class VerifyChangeEmailOtp implements ProfileEvent {
  const VerifyChangeEmailOtp({required this.email, required this.otp});

  final String email;
  final String otp;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyChangeEmailOtpCopyWith<VerifyChangeEmailOtp> get copyWith =>
      _$VerifyChangeEmailOtpCopyWithImpl<VerifyChangeEmailOtp>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyChangeEmailOtp &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, otp);

  @override
  String toString() {
    return 'ProfileEvent.verifyChangeEmailOtp(email: $email, otp: $otp)';
  }
}

/// @nodoc
abstract mixin class $VerifyChangeEmailOtpCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory $VerifyChangeEmailOtpCopyWith(VerifyChangeEmailOtp value,
          $Res Function(VerifyChangeEmailOtp) _then) =
      _$VerifyChangeEmailOtpCopyWithImpl;
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class _$VerifyChangeEmailOtpCopyWithImpl<$Res>
    implements $VerifyChangeEmailOtpCopyWith<$Res> {
  _$VerifyChangeEmailOtpCopyWithImpl(this._self, this._then);

  final VerifyChangeEmailOtp _self;
  final $Res Function(VerifyChangeEmailOtp) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? otp = null,
  }) {
    return _then(VerifyChangeEmailOtp(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ChangePassword implements ProfileEvent {
  const ChangePassword(
      {required this.oldPassword,
      required this.newPassword,
      required this.passwordConfirm});

  final String oldPassword;
  final String newPassword;
  final String passwordConfirm;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChangePasswordCopyWith<ChangePassword> get copyWith =>
      _$ChangePasswordCopyWithImpl<ChangePassword>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChangePassword &&
            (identical(other.oldPassword, oldPassword) ||
                other.oldPassword == oldPassword) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword) &&
            (identical(other.passwordConfirm, passwordConfirm) ||
                other.passwordConfirm == passwordConfirm));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, oldPassword, newPassword, passwordConfirm);

  @override
  String toString() {
    return 'ProfileEvent.changePassword(oldPassword: $oldPassword, newPassword: $newPassword, passwordConfirm: $passwordConfirm)';
  }
}

/// @nodoc
abstract mixin class $ChangePasswordCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory $ChangePasswordCopyWith(
          ChangePassword value, $Res Function(ChangePassword) _then) =
      _$ChangePasswordCopyWithImpl;
  @useResult
  $Res call({String oldPassword, String newPassword, String passwordConfirm});
}

/// @nodoc
class _$ChangePasswordCopyWithImpl<$Res>
    implements $ChangePasswordCopyWith<$Res> {
  _$ChangePasswordCopyWithImpl(this._self, this._then);

  final ChangePassword _self;
  final $Res Function(ChangePassword) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? oldPassword = null,
    Object? newPassword = null,
    Object? passwordConfirm = null,
  }) {
    return _then(ChangePassword(
      oldPassword: null == oldPassword
          ? _self.oldPassword
          : oldPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _self.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
              as String,
      passwordConfirm: null == passwordConfirm
          ? _self.passwordConfirm
          : passwordConfirm // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ProfileState {
  bool get isLoading;
  ProfileEntity? get profile;
  Failure? get failure;
  bool get updateSuccess;
  bool get changeEmailSuccess;
  bool get verifyOtpSuccess;
  bool get changePasswordSuccess;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileStateCopyWith<ProfileState> get copyWith =>
      _$ProfileStateCopyWithImpl<ProfileState>(
          this as ProfileState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.updateSuccess, updateSuccess) ||
                other.updateSuccess == updateSuccess) &&
            (identical(other.changeEmailSuccess, changeEmailSuccess) ||
                other.changeEmailSuccess == changeEmailSuccess) &&
            (identical(other.verifyOtpSuccess, verifyOtpSuccess) ||
                other.verifyOtpSuccess == verifyOtpSuccess) &&
            (identical(other.changePasswordSuccess, changePasswordSuccess) ||
                other.changePasswordSuccess == changePasswordSuccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      profile,
      failure,
      updateSuccess,
      changeEmailSuccess,
      verifyOtpSuccess,
      changePasswordSuccess);

  @override
  String toString() {
    return 'ProfileState(isLoading: $isLoading, profile: $profile, failure: $failure, updateSuccess: $updateSuccess, changeEmailSuccess: $changeEmailSuccess, verifyOtpSuccess: $verifyOtpSuccess, changePasswordSuccess: $changePasswordSuccess)';
  }
}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
          ProfileState value, $Res Function(ProfileState) _then) =
      _$ProfileStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      ProfileEntity? profile,
      Failure? failure,
      bool updateSuccess,
      bool changeEmailSuccess,
      bool verifyOtpSuccess,
      bool changePasswordSuccess});
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res> implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? profile = freezed,
    Object? failure = freezed,
    Object? updateSuccess = null,
    Object? changeEmailSuccess = null,
    Object? verifyOtpSuccess = null,
    Object? changePasswordSuccess = null,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      updateSuccess: null == updateSuccess
          ? _self.updateSuccess
          : updateSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      changeEmailSuccess: null == changeEmailSuccess
          ? _self.changeEmailSuccess
          : changeEmailSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      verifyOtpSuccess: null == verifyOtpSuccess
          ? _self.verifyOtpSuccess
          : verifyOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      changePasswordSuccess: null == changePasswordSuccess
          ? _self.changePasswordSuccess
          : changePasswordSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ProfileState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ProfileState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState():
        return $default(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ProfileState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            bool isLoading,
            ProfileEntity? profile,
            Failure? failure,
            bool updateSuccess,
            bool changeEmailSuccess,
            bool verifyOtpSuccess,
            bool changePasswordSuccess)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(
            _that.isLoading,
            _that.profile,
            _that.failure,
            _that.updateSuccess,
            _that.changeEmailSuccess,
            _that.verifyOtpSuccess,
            _that.changePasswordSuccess);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            bool isLoading,
            ProfileEntity? profile,
            Failure? failure,
            bool updateSuccess,
            bool changeEmailSuccess,
            bool verifyOtpSuccess,
            bool changePasswordSuccess)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState():
        return $default(
            _that.isLoading,
            _that.profile,
            _that.failure,
            _that.updateSuccess,
            _that.changeEmailSuccess,
            _that.verifyOtpSuccess,
            _that.changePasswordSuccess);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            bool isLoading,
            ProfileEntity? profile,
            Failure? failure,
            bool updateSuccess,
            bool changeEmailSuccess,
            bool verifyOtpSuccess,
            bool changePasswordSuccess)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(
            _that.isLoading,
            _that.profile,
            _that.failure,
            _that.updateSuccess,
            _that.changeEmailSuccess,
            _that.verifyOtpSuccess,
            _that.changePasswordSuccess);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProfileState implements ProfileState {
  const _ProfileState(
      {this.isLoading = false,
      this.profile,
      this.failure,
      this.updateSuccess = false,
      this.changeEmailSuccess = false,
      this.verifyOtpSuccess = false,
      this.changePasswordSuccess = false});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final ProfileEntity? profile;
  @override
  final Failure? failure;
  @override
  @JsonKey()
  final bool updateSuccess;
  @override
  @JsonKey()
  final bool changeEmailSuccess;
  @override
  @JsonKey()
  final bool verifyOtpSuccess;
  @override
  @JsonKey()
  final bool changePasswordSuccess;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileStateCopyWith<_ProfileState> get copyWith =>
      __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.updateSuccess, updateSuccess) ||
                other.updateSuccess == updateSuccess) &&
            (identical(other.changeEmailSuccess, changeEmailSuccess) ||
                other.changeEmailSuccess == changeEmailSuccess) &&
            (identical(other.verifyOtpSuccess, verifyOtpSuccess) ||
                other.verifyOtpSuccess == verifyOtpSuccess) &&
            (identical(other.changePasswordSuccess, changePasswordSuccess) ||
                other.changePasswordSuccess == changePasswordSuccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      profile,
      failure,
      updateSuccess,
      changeEmailSuccess,
      verifyOtpSuccess,
      changePasswordSuccess);

  @override
  String toString() {
    return 'ProfileState(isLoading: $isLoading, profile: $profile, failure: $failure, updateSuccess: $updateSuccess, changeEmailSuccess: $changeEmailSuccess, verifyOtpSuccess: $verifyOtpSuccess, changePasswordSuccess: $changePasswordSuccess)';
  }
}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res>
    implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(
          _ProfileState value, $Res Function(_ProfileState) _then) =
      __$ProfileStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      ProfileEntity? profile,
      Failure? failure,
      bool updateSuccess,
      bool changeEmailSuccess,
      bool verifyOtpSuccess,
      bool changePasswordSuccess});
}

/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? profile = freezed,
    Object? failure = freezed,
    Object? updateSuccess = null,
    Object? changeEmailSuccess = null,
    Object? verifyOtpSuccess = null,
    Object? changePasswordSuccess = null,
  }) {
    return _then(_ProfileState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      updateSuccess: null == updateSuccess
          ? _self.updateSuccess
          : updateSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      changeEmailSuccess: null == changeEmailSuccess
          ? _self.changeEmailSuccess
          : changeEmailSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      verifyOtpSuccess: null == verifyOtpSuccess
          ? _self.verifyOtpSuccess
          : verifyOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      changePasswordSuccess: null == changePasswordSuccess
          ? _self.changePasswordSuccess
          : changePasswordSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
