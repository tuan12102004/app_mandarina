// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthEvent {
  String get email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthEventCopyWith<AuthEvent> get copyWith =>
      _$AuthEventCopyWithImpl<AuthEvent>(this as AuthEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthEvent &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'AuthEvent(email: $email)';
  }
}

/// @nodoc
abstract mixin class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) _then) =
      _$AuthEventCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res> implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._self, this._then);

  final AuthEvent _self;
  final $Res Function(AuthEvent) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_self.copyWith(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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
    TResult Function(Login value)? login,
    TResult Function(SendOtp value)? sendOtp,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ForgotPass value)? forgotPass,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Login() when login != null:
        return login(_that);
      case SendOtp() when sendOtp != null:
        return sendOtp(_that);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that);
      case VerifyOtp() when verifyOtp != null:
        return verifyOtp(_that);
      case ForgotPass() when forgotPass != null:
        return forgotPass(_that);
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
    required TResult Function(Login value) login,
    required TResult Function(SendOtp value) sendOtp,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ForgotPass value) forgotPass,
  }) {
    final _that = this;
    switch (_that) {
      case Login():
        return login(_that);
      case SendOtp():
        return sendOtp(_that);
      case ResendOtp():
        return resendOtp(_that);
      case VerifyOtp():
        return verifyOtp(_that);
      case ForgotPass():
        return forgotPass(_that);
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
    TResult? Function(Login value)? login,
    TResult? Function(SendOtp value)? sendOtp,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ForgotPass value)? forgotPass,
  }) {
    final _that = this;
    switch (_that) {
      case Login() when login != null:
        return login(_that);
      case SendOtp() when sendOtp != null:
        return sendOtp(_that);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that);
      case VerifyOtp() when verifyOtp != null:
        return verifyOtp(_that);
      case ForgotPass() when forgotPass != null:
        return forgotPass(_that);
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
    TResult Function(String email, String password)? login,
    TResult Function(String email)? sendOtp,
    TResult Function(String email)? resendOtp,
    TResult Function(String email, String otp)? verifyOtp,
    TResult Function(String email, String password, String passwordConfirm)?
        forgotPass,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Login() when login != null:
        return login(_that.email, _that.password);
      case SendOtp() when sendOtp != null:
        return sendOtp(_that.email);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that.email);
      case VerifyOtp() when verifyOtp != null:
        return verifyOtp(_that.email, _that.otp);
      case ForgotPass() when forgotPass != null:
        return forgotPass(_that.email, _that.password, _that.passwordConfirm);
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
    required TResult Function(String email, String password) login,
    required TResult Function(String email) sendOtp,
    required TResult Function(String email) resendOtp,
    required TResult Function(String email, String otp) verifyOtp,
    required TResult Function(
            String email, String password, String passwordConfirm)
        forgotPass,
  }) {
    final _that = this;
    switch (_that) {
      case Login():
        return login(_that.email, _that.password);
      case SendOtp():
        return sendOtp(_that.email);
      case ResendOtp():
        return resendOtp(_that.email);
      case VerifyOtp():
        return verifyOtp(_that.email, _that.otp);
      case ForgotPass():
        return forgotPass(_that.email, _that.password, _that.passwordConfirm);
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
    TResult? Function(String email, String password)? login,
    TResult? Function(String email)? sendOtp,
    TResult? Function(String email)? resendOtp,
    TResult? Function(String email, String otp)? verifyOtp,
    TResult? Function(String email, String password, String passwordConfirm)?
        forgotPass,
  }) {
    final _that = this;
    switch (_that) {
      case Login() when login != null:
        return login(_that.email, _that.password);
      case SendOtp() when sendOtp != null:
        return sendOtp(_that.email);
      case ResendOtp() when resendOtp != null:
        return resendOtp(_that.email);
      case VerifyOtp() when verifyOtp != null:
        return verifyOtp(_that.email, _that.otp);
      case ForgotPass() when forgotPass != null:
        return forgotPass(_that.email, _that.password, _that.passwordConfirm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Login implements AuthEvent {
  const Login({required this.email, required this.password});

  @override
  final String email;
  final String password;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginCopyWith<Login> get copyWith =>
      _$LoginCopyWithImpl<Login>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Login &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  @override
  String toString() {
    return 'AuthEvent.login(email: $email, password: $password)';
  }
}

/// @nodoc
abstract mixin class $LoginCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LoginCopyWith(Login value, $Res Function(Login) _then) =
      _$LoginCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class _$LoginCopyWithImpl<$Res> implements $LoginCopyWith<$Res> {
  _$LoginCopyWithImpl(this._self, this._then);

  final Login _self;
  final $Res Function(Login) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(Login(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SendOtp implements AuthEvent {
  const SendOtp({required this.email});

  @override
  final String email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendOtpCopyWith<SendOtp> get copyWith =>
      _$SendOtpCopyWithImpl<SendOtp>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendOtp &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'AuthEvent.sendOtp(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SendOtpCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $SendOtpCopyWith(SendOtp value, $Res Function(SendOtp) _then) =
      _$SendOtpCopyWithImpl;
  @override
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$SendOtpCopyWithImpl<$Res> implements $SendOtpCopyWith<$Res> {
  _$SendOtpCopyWithImpl(this._self, this._then);

  final SendOtp _self;
  final $Res Function(SendOtp) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(SendOtp(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ResendOtp implements AuthEvent {
  const ResendOtp({required this.email});

  @override
  final String email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResendOtpCopyWith<ResendOtp> get copyWith =>
      _$ResendOtpCopyWithImpl<ResendOtp>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResendOtp &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'AuthEvent.resendOtp(email: $email)';
  }
}

/// @nodoc
abstract mixin class $ResendOtpCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $ResendOtpCopyWith(ResendOtp value, $Res Function(ResendOtp) _then) =
      _$ResendOtpCopyWithImpl;
  @override
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$ResendOtpCopyWithImpl<$Res> implements $ResendOtpCopyWith<$Res> {
  _$ResendOtpCopyWithImpl(this._self, this._then);

  final ResendOtp _self;
  final $Res Function(ResendOtp) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(ResendOtp(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class VerifyOtp implements AuthEvent {
  const VerifyOtp({required this.email, required this.otp});

  @override
  final String email;
  final String otp;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyOtpCopyWith<VerifyOtp> get copyWith =>
      _$VerifyOtpCopyWithImpl<VerifyOtp>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyOtp &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, otp);

  @override
  String toString() {
    return 'AuthEvent.verifyOtp(email: $email, otp: $otp)';
  }
}

/// @nodoc
abstract mixin class $VerifyOtpCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $VerifyOtpCopyWith(VerifyOtp value, $Res Function(VerifyOtp) _then) =
      _$VerifyOtpCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class _$VerifyOtpCopyWithImpl<$Res> implements $VerifyOtpCopyWith<$Res> {
  _$VerifyOtpCopyWithImpl(this._self, this._then);

  final VerifyOtp _self;
  final $Res Function(VerifyOtp) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? otp = null,
  }) {
    return _then(VerifyOtp(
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

class ForgotPass implements AuthEvent {
  const ForgotPass(
      {required this.email,
      required this.password,
      required this.passwordConfirm});

  @override
  final String email;
  final String password;
  final String passwordConfirm;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ForgotPassCopyWith<ForgotPass> get copyWith =>
      _$ForgotPassCopyWithImpl<ForgotPass>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ForgotPass &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.passwordConfirm, passwordConfirm) ||
                other.passwordConfirm == passwordConfirm));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, email, password, passwordConfirm);

  @override
  String toString() {
    return 'AuthEvent.forgotPass(email: $email, password: $password, passwordConfirm: $passwordConfirm)';
  }
}

/// @nodoc
abstract mixin class $ForgotPassCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $ForgotPassCopyWith(
          ForgotPass value, $Res Function(ForgotPass) _then) =
      _$ForgotPassCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String password, String passwordConfirm});
}

/// @nodoc
class _$ForgotPassCopyWithImpl<$Res> implements $ForgotPassCopyWith<$Res> {
  _$ForgotPassCopyWithImpl(this._self, this._then);

  final ForgotPass _self;
  final $Res Function(ForgotPass) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? passwordConfirm = null,
  }) {
    return _then(ForgotPass(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      passwordConfirm: null == passwordConfirm
          ? _self.passwordConfirm
          : passwordConfirm // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$AuthState {
  bool get isLoading;
  bool get isSendOtpSuccess;
  bool get isReSendOtpSuccess;
  bool get resultVerifyOtp;
  bool get resultForgotPass;
  String? get accessToken;
  Failure? get failure;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthStateCopyWith<AuthState> get copyWith =>
      _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSendOtpSuccess, isSendOtpSuccess) ||
                other.isSendOtpSuccess == isSendOtpSuccess) &&
            (identical(other.isReSendOtpSuccess, isReSendOtpSuccess) ||
                other.isReSendOtpSuccess == isReSendOtpSuccess) &&
            (identical(other.resultVerifyOtp, resultVerifyOtp) ||
                other.resultVerifyOtp == resultVerifyOtp) &&
            (identical(other.resultForgotPass, resultForgotPass) ||
                other.resultForgotPass == resultForgotPass) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSendOtpSuccess,
      isReSendOtpSuccess,
      resultVerifyOtp,
      resultForgotPass,
      accessToken,
      failure);

  @override
  String toString() {
    return 'AuthState(isLoading: $isLoading, isSendOtpSuccess: $isSendOtpSuccess, isReSendOtpSuccess: $isReSendOtpSuccess, resultVerifyOtp: $resultVerifyOtp, resultForgotPass: $resultForgotPass, accessToken: $accessToken, failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) =
      _$AuthStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSendOtpSuccess,
      bool isReSendOtpSuccess,
      bool resultVerifyOtp,
      bool resultForgotPass,
      String? accessToken,
      Failure? failure});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res> implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSendOtpSuccess = null,
    Object? isReSendOtpSuccess = null,
    Object? resultVerifyOtp = null,
    Object? resultForgotPass = null,
    Object? accessToken = freezed,
    Object? failure = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSendOtpSuccess: null == isSendOtpSuccess
          ? _self.isSendOtpSuccess
          : isSendOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isReSendOtpSuccess: null == isReSendOtpSuccess
          ? _self.isReSendOtpSuccess
          : isReSendOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      resultVerifyOtp: null == resultVerifyOtp
          ? _self.resultVerifyOtp
          : resultVerifyOtp // ignore: cast_nullable_to_non_nullable
              as bool,
      resultForgotPass: null == resultForgotPass
          ? _self.resultForgotPass
          : resultForgotPass // ignore: cast_nullable_to_non_nullable
              as bool,
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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
    TResult Function(_AuthState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthState() when $default != null:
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
    TResult Function(_AuthState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthState():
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
    TResult? Function(_AuthState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthState() when $default != null:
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
            bool isSendOtpSuccess,
            bool isReSendOtpSuccess,
            bool resultVerifyOtp,
            bool resultForgotPass,
            String? accessToken,
            Failure? failure)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSendOtpSuccess,
            _that.isReSendOtpSuccess,
            _that.resultVerifyOtp,
            _that.resultForgotPass,
            _that.accessToken,
            _that.failure);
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
            bool isSendOtpSuccess,
            bool isReSendOtpSuccess,
            bool resultVerifyOtp,
            bool resultForgotPass,
            String? accessToken,
            Failure? failure)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthState():
        return $default(
            _that.isLoading,
            _that.isSendOtpSuccess,
            _that.isReSendOtpSuccess,
            _that.resultVerifyOtp,
            _that.resultForgotPass,
            _that.accessToken,
            _that.failure);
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
            bool isSendOtpSuccess,
            bool isReSendOtpSuccess,
            bool resultVerifyOtp,
            bool resultForgotPass,
            String? accessToken,
            Failure? failure)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSendOtpSuccess,
            _that.isReSendOtpSuccess,
            _that.resultVerifyOtp,
            _that.resultForgotPass,
            _that.accessToken,
            _that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AuthState implements AuthState {
  const _AuthState(
      {this.isLoading = false,
      this.isSendOtpSuccess = false,
      this.isReSendOtpSuccess = false,
      this.resultVerifyOtp = false,
      this.resultForgotPass = false,
      this.accessToken,
      this.failure});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSendOtpSuccess;
  @override
  @JsonKey()
  final bool isReSendOtpSuccess;
  @override
  @JsonKey()
  final bool resultVerifyOtp;
  @override
  @JsonKey()
  final bool resultForgotPass;
  @override
  final String? accessToken;
  @override
  final Failure? failure;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthStateCopyWith<_AuthState> get copyWith =>
      __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSendOtpSuccess, isSendOtpSuccess) ||
                other.isSendOtpSuccess == isSendOtpSuccess) &&
            (identical(other.isReSendOtpSuccess, isReSendOtpSuccess) ||
                other.isReSendOtpSuccess == isReSendOtpSuccess) &&
            (identical(other.resultVerifyOtp, resultVerifyOtp) ||
                other.resultVerifyOtp == resultVerifyOtp) &&
            (identical(other.resultForgotPass, resultForgotPass) ||
                other.resultForgotPass == resultForgotPass) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSendOtpSuccess,
      isReSendOtpSuccess,
      resultVerifyOtp,
      resultForgotPass,
      accessToken,
      failure);

  @override
  String toString() {
    return 'AuthState(isLoading: $isLoading, isSendOtpSuccess: $isSendOtpSuccess, isReSendOtpSuccess: $isReSendOtpSuccess, resultVerifyOtp: $resultVerifyOtp, resultForgotPass: $resultForgotPass, accessToken: $accessToken, failure: $failure)';
  }
}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(
          _AuthState value, $Res Function(_AuthState) _then) =
      __$AuthStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSendOtpSuccess,
      bool isReSendOtpSuccess,
      bool resultVerifyOtp,
      bool resultForgotPass,
      String? accessToken,
      Failure? failure});
}

/// @nodoc
class __$AuthStateCopyWithImpl<$Res> implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSendOtpSuccess = null,
    Object? isReSendOtpSuccess = null,
    Object? resultVerifyOtp = null,
    Object? resultForgotPass = null,
    Object? accessToken = freezed,
    Object? failure = freezed,
  }) {
    return _then(_AuthState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSendOtpSuccess: null == isSendOtpSuccess
          ? _self.isSendOtpSuccess
          : isSendOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isReSendOtpSuccess: null == isReSendOtpSuccess
          ? _self.isReSendOtpSuccess
          : isReSendOtpSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      resultVerifyOtp: null == resultVerifyOtp
          ? _self.resultVerifyOtp
          : resultVerifyOtp // ignore: cast_nullable_to_non_nullable
              as bool,
      resultForgotPass: null == resultForgotPass
          ? _self.resultForgotPass
          : resultForgotPass // ignore: cast_nullable_to_non_nullable
              as bool,
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
