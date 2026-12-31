// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connected_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ConnectedAccount _$ConnectedAccountFromJson(Map<String, dynamic> json) {
  return _ConnectedAccount.fromJson(json);
}

/// @nodoc
mixin _$ConnectedAccount {
  String get id => throw _privateConstructorUsedError;
  String get platform =>
      throw _privateConstructorUsedError; // instagram, youtube, tiktok
  String get username => throw _privateConstructorUsedError;
  bool get connected => throw _privateConstructorUsedError;
  DateTime? get connectedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConnectedAccountCopyWith<ConnectedAccount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConnectedAccountCopyWith<$Res> {
  factory $ConnectedAccountCopyWith(
          ConnectedAccount value, $Res Function(ConnectedAccount) then) =
      _$ConnectedAccountCopyWithImpl<$Res, ConnectedAccount>;
  @useResult
  $Res call(
      {String id,
      String platform,
      String username,
      bool connected,
      DateTime? connectedAt});
}

/// @nodoc
class _$ConnectedAccountCopyWithImpl<$Res, $Val extends ConnectedAccount>
    implements $ConnectedAccountCopyWith<$Res> {
  _$ConnectedAccountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? platform = null,
    Object? username = null,
    Object? connected = null,
    Object? connectedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      platform: null == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      connected: null == connected
          ? _value.connected
          : connected // ignore: cast_nullable_to_non_nullable
              as bool,
      connectedAt: freezed == connectedAt
          ? _value.connectedAt
          : connectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConnectedAccountImplCopyWith<$Res>
    implements $ConnectedAccountCopyWith<$Res> {
  factory _$$ConnectedAccountImplCopyWith(_$ConnectedAccountImpl value,
          $Res Function(_$ConnectedAccountImpl) then) =
      __$$ConnectedAccountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String platform,
      String username,
      bool connected,
      DateTime? connectedAt});
}

/// @nodoc
class __$$ConnectedAccountImplCopyWithImpl<$Res>
    extends _$ConnectedAccountCopyWithImpl<$Res, _$ConnectedAccountImpl>
    implements _$$ConnectedAccountImplCopyWith<$Res> {
  __$$ConnectedAccountImplCopyWithImpl(_$ConnectedAccountImpl _value,
      $Res Function(_$ConnectedAccountImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? platform = null,
    Object? username = null,
    Object? connected = null,
    Object? connectedAt = freezed,
  }) {
    return _then(_$ConnectedAccountImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      platform: null == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      connected: null == connected
          ? _value.connected
          : connected // ignore: cast_nullable_to_non_nullable
              as bool,
      connectedAt: freezed == connectedAt
          ? _value.connectedAt
          : connectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConnectedAccountImpl implements _ConnectedAccount {
  const _$ConnectedAccountImpl(
      {required this.id,
      required this.platform,
      required this.username,
      required this.connected,
      this.connectedAt});

  factory _$ConnectedAccountImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConnectedAccountImplFromJson(json);

  @override
  final String id;
  @override
  final String platform;
// instagram, youtube, tiktok
  @override
  final String username;
  @override
  final bool connected;
  @override
  final DateTime? connectedAt;

  @override
  String toString() {
    return 'ConnectedAccount(id: $id, platform: $platform, username: $username, connected: $connected, connectedAt: $connectedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectedAccountImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.connected, connected) ||
                other.connected == connected) &&
            (identical(other.connectedAt, connectedAt) ||
                other.connectedAt == connectedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, platform, username, connected, connectedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectedAccountImplCopyWith<_$ConnectedAccountImpl> get copyWith =>
      __$$ConnectedAccountImplCopyWithImpl<_$ConnectedAccountImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConnectedAccountImplToJson(
      this,
    );
  }
}

abstract class _ConnectedAccount implements ConnectedAccount {
  const factory _ConnectedAccount(
      {required final String id,
      required final String platform,
      required final String username,
      required final bool connected,
      final DateTime? connectedAt}) = _$ConnectedAccountImpl;

  factory _ConnectedAccount.fromJson(Map<String, dynamic> json) =
      _$ConnectedAccountImpl.fromJson;

  @override
  String get id;
  @override
  String get platform;
  @override // instagram, youtube, tiktok
  String get username;
  @override
  bool get connected;
  @override
  DateTime? get connectedAt;
  @override
  @JsonKey(ignore: true)
  _$$ConnectedAccountImplCopyWith<_$ConnectedAccountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
