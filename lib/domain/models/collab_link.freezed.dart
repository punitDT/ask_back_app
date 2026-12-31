// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collab_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CollabLink _$CollabLinkFromJson(Map<String, dynamic> json) {
  return _CollabLink.fromJson(json);
}

/// @nodoc
mixin _$CollabLink {
  String get id => throw _privateConstructorUsedError;
  String get topicId => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  DateTime get expiresAt => throw _privateConstructorUsedError;
  String get access => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CollabLinkCopyWith<CollabLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollabLinkCopyWith<$Res> {
  factory $CollabLinkCopyWith(
          CollabLink value, $Res Function(CollabLink) then) =
      _$CollabLinkCopyWithImpl<$Res, CollabLink>;
  @useResult
  $Res call(
      {String id,
      String topicId,
      String token,
      DateTime expiresAt,
      String access});
}

/// @nodoc
class _$CollabLinkCopyWithImpl<$Res, $Val extends CollabLink>
    implements $CollabLinkCopyWith<$Res> {
  _$CollabLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? token = null,
    Object? expiresAt = null,
    Object? access = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      access: null == access
          ? _value.access
          : access // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CollabLinkImplCopyWith<$Res>
    implements $CollabLinkCopyWith<$Res> {
  factory _$$CollabLinkImplCopyWith(
          _$CollabLinkImpl value, $Res Function(_$CollabLinkImpl) then) =
      __$$CollabLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String topicId,
      String token,
      DateTime expiresAt,
      String access});
}

/// @nodoc
class __$$CollabLinkImplCopyWithImpl<$Res>
    extends _$CollabLinkCopyWithImpl<$Res, _$CollabLinkImpl>
    implements _$$CollabLinkImplCopyWith<$Res> {
  __$$CollabLinkImplCopyWithImpl(
      _$CollabLinkImpl _value, $Res Function(_$CollabLinkImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? token = null,
    Object? expiresAt = null,
    Object? access = null,
  }) {
    return _then(_$CollabLinkImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      access: null == access
          ? _value.access
          : access // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CollabLinkImpl implements _CollabLink {
  const _$CollabLinkImpl(
      {required this.id,
      required this.topicId,
      required this.token,
      required this.expiresAt,
      required this.access});

  factory _$CollabLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollabLinkImplFromJson(json);

  @override
  final String id;
  @override
  final String topicId;
  @override
  final String token;
  @override
  final DateTime expiresAt;
  @override
  final String access;

  @override
  String toString() {
    return 'CollabLink(id: $id, topicId: $topicId, token: $token, expiresAt: $expiresAt, access: $access)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollabLinkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.access, access) || other.access == access));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, topicId, token, expiresAt, access);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CollabLinkImplCopyWith<_$CollabLinkImpl> get copyWith =>
      __$$CollabLinkImplCopyWithImpl<_$CollabLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CollabLinkImplToJson(
      this,
    );
  }
}

abstract class _CollabLink implements CollabLink {
  const factory _CollabLink(
      {required final String id,
      required final String topicId,
      required final String token,
      required final DateTime expiresAt,
      required final String access}) = _$CollabLinkImpl;

  factory _CollabLink.fromJson(Map<String, dynamic> json) =
      _$CollabLinkImpl.fromJson;

  @override
  String get id;
  @override
  String get topicId;
  @override
  String get token;
  @override
  DateTime get expiresAt;
  @override
  String get access;
  @override
  @JsonKey(ignore: true)
  _$$CollabLinkImplCopyWith<_$CollabLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
