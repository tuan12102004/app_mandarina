// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setting_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SettingEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingEvent()';
  }
}

/// @nodoc
class $SettingEventCopyWith<$Res> {
  $SettingEventCopyWith(SettingEvent _, $Res Function(SettingEvent) __);
}

/// Adds pattern-matching-related methods to [SettingEvent].
extension SettingEventPatterns on SettingEvent {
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
    TResult Function(GetSetting value)? getSetting,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting() when getSetting != null:
        return getSetting(_that);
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
    required TResult Function(GetSetting value) getSetting,
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting():
        return getSetting(_that);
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
    TResult? Function(GetSetting value)? getSetting,
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting() when getSetting != null:
        return getSetting(_that);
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
    TResult Function()? getSetting,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting() when getSetting != null:
        return getSetting();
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
    required TResult Function() getSetting,
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting():
        return getSetting();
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
    TResult? Function()? getSetting,
  }) {
    final _that = this;
    switch (_that) {
      case GetSetting() when getSetting != null:
        return getSetting();
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetSetting implements SettingEvent {
  const GetSetting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetSetting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingEvent.getSetting()';
  }
}

/// @nodoc
mixin _$SettingState {
  bool get isLoading;
  Failure? get failure; // Value
  String? get instagram;
  String? get information;
  String? get siteLogo;
  String? get zalo;
  String? get hotline;
  String? get address;
  String? get email;
  String? get facebook; // Name / Title
  String? get instagramName;
  String? get zaloName;
  String? get hotlineName;
  String? get emailName;
  String? get facebookName;
  String? get addressName;

  /// Create a copy of SettingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettingStateCopyWith<SettingState> get copyWith =>
      _$SettingStateCopyWithImpl<SettingState>(
          this as SettingState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.instagram, instagram) ||
                other.instagram == instagram) &&
            (identical(other.information, information) ||
                other.information == information) &&
            (identical(other.siteLogo, siteLogo) ||
                other.siteLogo == siteLogo) &&
            (identical(other.zalo, zalo) || other.zalo == zalo) &&
            (identical(other.hotline, hotline) || other.hotline == hotline) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.facebook, facebook) ||
                other.facebook == facebook) &&
            (identical(other.instagramName, instagramName) ||
                other.instagramName == instagramName) &&
            (identical(other.zaloName, zaloName) ||
                other.zaloName == zaloName) &&
            (identical(other.hotlineName, hotlineName) ||
                other.hotlineName == hotlineName) &&
            (identical(other.emailName, emailName) ||
                other.emailName == emailName) &&
            (identical(other.facebookName, facebookName) ||
                other.facebookName == facebookName) &&
            (identical(other.addressName, addressName) ||
                other.addressName == addressName));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      failure,
      instagram,
      information,
      siteLogo,
      zalo,
      hotline,
      address,
      email,
      facebook,
      instagramName,
      zaloName,
      hotlineName,
      emailName,
      facebookName,
      addressName);

  @override
  String toString() {
    return 'SettingState(isLoading: $isLoading, failure: $failure, instagram: $instagram, information: $information, siteLogo: $siteLogo, zalo: $zalo, hotline: $hotline, address: $address, email: $email, facebook: $facebook, instagramName: $instagramName, zaloName: $zaloName, hotlineName: $hotlineName, emailName: $emailName, facebookName: $facebookName, addressName: $addressName)';
  }
}

/// @nodoc
abstract mixin class $SettingStateCopyWith<$Res> {
  factory $SettingStateCopyWith(
          SettingState value, $Res Function(SettingState) _then) =
      _$SettingStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      Failure? failure,
      String? instagram,
      String? information,
      String? siteLogo,
      String? zalo,
      String? hotline,
      String? address,
      String? email,
      String? facebook,
      String? instagramName,
      String? zaloName,
      String? hotlineName,
      String? emailName,
      String? facebookName,
      String? addressName});
}

/// @nodoc
class _$SettingStateCopyWithImpl<$Res> implements $SettingStateCopyWith<$Res> {
  _$SettingStateCopyWithImpl(this._self, this._then);

  final SettingState _self;
  final $Res Function(SettingState) _then;

  /// Create a copy of SettingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? failure = freezed,
    Object? instagram = freezed,
    Object? information = freezed,
    Object? siteLogo = freezed,
    Object? zalo = freezed,
    Object? hotline = freezed,
    Object? address = freezed,
    Object? email = freezed,
    Object? facebook = freezed,
    Object? instagramName = freezed,
    Object? zaloName = freezed,
    Object? hotlineName = freezed,
    Object? emailName = freezed,
    Object? facebookName = freezed,
    Object? addressName = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      instagram: freezed == instagram
          ? _self.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      information: freezed == information
          ? _self.information
          : information // ignore: cast_nullable_to_non_nullable
              as String?,
      siteLogo: freezed == siteLogo
          ? _self.siteLogo
          : siteLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      zalo: freezed == zalo
          ? _self.zalo
          : zalo // ignore: cast_nullable_to_non_nullable
              as String?,
      hotline: freezed == hotline
          ? _self.hotline
          : hotline // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _self.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      instagramName: freezed == instagramName
          ? _self.instagramName
          : instagramName // ignore: cast_nullable_to_non_nullable
              as String?,
      zaloName: freezed == zaloName
          ? _self.zaloName
          : zaloName // ignore: cast_nullable_to_non_nullable
              as String?,
      hotlineName: freezed == hotlineName
          ? _self.hotlineName
          : hotlineName // ignore: cast_nullable_to_non_nullable
              as String?,
      emailName: freezed == emailName
          ? _self.emailName
          : emailName // ignore: cast_nullable_to_non_nullable
              as String?,
      facebookName: freezed == facebookName
          ? _self.facebookName
          : facebookName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressName: freezed == addressName
          ? _self.addressName
          : addressName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SettingState].
extension SettingStatePatterns on SettingState {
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
    TResult Function(_SettingState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingState() when $default != null:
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
    TResult Function(_SettingState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingState():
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
    TResult? Function(_SettingState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingState() when $default != null:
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
            Failure? failure,
            String? instagram,
            String? information,
            String? siteLogo,
            String? zalo,
            String? hotline,
            String? address,
            String? email,
            String? facebook,
            String? instagramName,
            String? zaloName,
            String? hotlineName,
            String? emailName,
            String? facebookName,
            String? addressName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingState() when $default != null:
        return $default(
            _that.isLoading,
            _that.failure,
            _that.instagram,
            _that.information,
            _that.siteLogo,
            _that.zalo,
            _that.hotline,
            _that.address,
            _that.email,
            _that.facebook,
            _that.instagramName,
            _that.zaloName,
            _that.hotlineName,
            _that.emailName,
            _that.facebookName,
            _that.addressName);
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
            Failure? failure,
            String? instagram,
            String? information,
            String? siteLogo,
            String? zalo,
            String? hotline,
            String? address,
            String? email,
            String? facebook,
            String? instagramName,
            String? zaloName,
            String? hotlineName,
            String? emailName,
            String? facebookName,
            String? addressName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingState():
        return $default(
            _that.isLoading,
            _that.failure,
            _that.instagram,
            _that.information,
            _that.siteLogo,
            _that.zalo,
            _that.hotline,
            _that.address,
            _that.email,
            _that.facebook,
            _that.instagramName,
            _that.zaloName,
            _that.hotlineName,
            _that.emailName,
            _that.facebookName,
            _that.addressName);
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
            Failure? failure,
            String? instagram,
            String? information,
            String? siteLogo,
            String? zalo,
            String? hotline,
            String? address,
            String? email,
            String? facebook,
            String? instagramName,
            String? zaloName,
            String? hotlineName,
            String? emailName,
            String? facebookName,
            String? addressName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingState() when $default != null:
        return $default(
            _that.isLoading,
            _that.failure,
            _that.instagram,
            _that.information,
            _that.siteLogo,
            _that.zalo,
            _that.hotline,
            _that.address,
            _that.email,
            _that.facebook,
            _that.instagramName,
            _that.zaloName,
            _that.hotlineName,
            _that.emailName,
            _that.facebookName,
            _that.addressName);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SettingState implements SettingState {
  const _SettingState(
      {this.isLoading = false,
      this.failure,
      this.instagram,
      this.information,
      this.siteLogo,
      this.zalo,
      this.hotline,
      this.address,
      this.email,
      this.facebook,
      this.instagramName,
      this.zaloName,
      this.hotlineName,
      this.emailName,
      this.facebookName,
      this.addressName});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final Failure? failure;
// Value
  @override
  final String? instagram;
  @override
  final String? information;
  @override
  final String? siteLogo;
  @override
  final String? zalo;
  @override
  final String? hotline;
  @override
  final String? address;
  @override
  final String? email;
  @override
  final String? facebook;
// Name / Title
  @override
  final String? instagramName;
  @override
  final String? zaloName;
  @override
  final String? hotlineName;
  @override
  final String? emailName;
  @override
  final String? facebookName;
  @override
  final String? addressName;

  /// Create a copy of SettingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettingStateCopyWith<_SettingState> get copyWith =>
      __$SettingStateCopyWithImpl<_SettingState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SettingState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.instagram, instagram) ||
                other.instagram == instagram) &&
            (identical(other.information, information) ||
                other.information == information) &&
            (identical(other.siteLogo, siteLogo) ||
                other.siteLogo == siteLogo) &&
            (identical(other.zalo, zalo) || other.zalo == zalo) &&
            (identical(other.hotline, hotline) || other.hotline == hotline) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.facebook, facebook) ||
                other.facebook == facebook) &&
            (identical(other.instagramName, instagramName) ||
                other.instagramName == instagramName) &&
            (identical(other.zaloName, zaloName) ||
                other.zaloName == zaloName) &&
            (identical(other.hotlineName, hotlineName) ||
                other.hotlineName == hotlineName) &&
            (identical(other.emailName, emailName) ||
                other.emailName == emailName) &&
            (identical(other.facebookName, facebookName) ||
                other.facebookName == facebookName) &&
            (identical(other.addressName, addressName) ||
                other.addressName == addressName));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      failure,
      instagram,
      information,
      siteLogo,
      zalo,
      hotline,
      address,
      email,
      facebook,
      instagramName,
      zaloName,
      hotlineName,
      emailName,
      facebookName,
      addressName);

  @override
  String toString() {
    return 'SettingState(isLoading: $isLoading, failure: $failure, instagram: $instagram, information: $information, siteLogo: $siteLogo, zalo: $zalo, hotline: $hotline, address: $address, email: $email, facebook: $facebook, instagramName: $instagramName, zaloName: $zaloName, hotlineName: $hotlineName, emailName: $emailName, facebookName: $facebookName, addressName: $addressName)';
  }
}

/// @nodoc
abstract mixin class _$SettingStateCopyWith<$Res>
    implements $SettingStateCopyWith<$Res> {
  factory _$SettingStateCopyWith(
          _SettingState value, $Res Function(_SettingState) _then) =
      __$SettingStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      Failure? failure,
      String? instagram,
      String? information,
      String? siteLogo,
      String? zalo,
      String? hotline,
      String? address,
      String? email,
      String? facebook,
      String? instagramName,
      String? zaloName,
      String? hotlineName,
      String? emailName,
      String? facebookName,
      String? addressName});
}

/// @nodoc
class __$SettingStateCopyWithImpl<$Res>
    implements _$SettingStateCopyWith<$Res> {
  __$SettingStateCopyWithImpl(this._self, this._then);

  final _SettingState _self;
  final $Res Function(_SettingState) _then;

  /// Create a copy of SettingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? failure = freezed,
    Object? instagram = freezed,
    Object? information = freezed,
    Object? siteLogo = freezed,
    Object? zalo = freezed,
    Object? hotline = freezed,
    Object? address = freezed,
    Object? email = freezed,
    Object? facebook = freezed,
    Object? instagramName = freezed,
    Object? zaloName = freezed,
    Object? hotlineName = freezed,
    Object? emailName = freezed,
    Object? facebookName = freezed,
    Object? addressName = freezed,
  }) {
    return _then(_SettingState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      instagram: freezed == instagram
          ? _self.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      information: freezed == information
          ? _self.information
          : information // ignore: cast_nullable_to_non_nullable
              as String?,
      siteLogo: freezed == siteLogo
          ? _self.siteLogo
          : siteLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      zalo: freezed == zalo
          ? _self.zalo
          : zalo // ignore: cast_nullable_to_non_nullable
              as String?,
      hotline: freezed == hotline
          ? _self.hotline
          : hotline // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _self.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      instagramName: freezed == instagramName
          ? _self.instagramName
          : instagramName // ignore: cast_nullable_to_non_nullable
              as String?,
      zaloName: freezed == zaloName
          ? _self.zaloName
          : zaloName // ignore: cast_nullable_to_non_nullable
              as String?,
      hotlineName: freezed == hotlineName
          ? _self.hotlineName
          : hotlineName // ignore: cast_nullable_to_non_nullable
              as String?,
      emailName: freezed == emailName
          ? _self.emailName
          : emailName // ignore: cast_nullable_to_non_nullable
              as String?,
      facebookName: freezed == facebookName
          ? _self.facebookName
          : facebookName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressName: freezed == addressName
          ? _self.addressName
          : addressName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
