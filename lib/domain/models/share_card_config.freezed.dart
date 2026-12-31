// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_card_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ShareCardConfig _$ShareCardConfigFromJson(Map<String, dynamic> json) {
  return _ShareCardConfig.fromJson(json);
}

/// @nodoc
mixin _$ShareCardConfig {
  String get topicId => throw _privateConstructorUsedError;
  int get colorIndex => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShareCardConfigCopyWith<ShareCardConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShareCardConfigCopyWith<$Res> {
  factory $ShareCardConfigCopyWith(
          ShareCardConfig value, $Res Function(ShareCardConfig) then) =
      _$ShareCardConfigCopyWithImpl<$Res, ShareCardConfig>;
  @useResult
  $Res call({String topicId, int colorIndex});
}

/// @nodoc
class _$ShareCardConfigCopyWithImpl<$Res, $Val extends ShareCardConfig>
    implements $ShareCardConfigCopyWith<$Res> {
  _$ShareCardConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? colorIndex = null,
  }) {
    return _then(_value.copyWith(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      colorIndex: null == colorIndex
          ? _value.colorIndex
          : colorIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShareCardConfigImplCopyWith<$Res>
    implements $ShareCardConfigCopyWith<$Res> {
  factory _$$ShareCardConfigImplCopyWith(_$ShareCardConfigImpl value,
          $Res Function(_$ShareCardConfigImpl) then) =
      __$$ShareCardConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String topicId, int colorIndex});
}

/// @nodoc
class __$$ShareCardConfigImplCopyWithImpl<$Res>
    extends _$ShareCardConfigCopyWithImpl<$Res, _$ShareCardConfigImpl>
    implements _$$ShareCardConfigImplCopyWith<$Res> {
  __$$ShareCardConfigImplCopyWithImpl(
      _$ShareCardConfigImpl _value, $Res Function(_$ShareCardConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topicId = null,
    Object? colorIndex = null,
  }) {
    return _then(_$ShareCardConfigImpl(
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      colorIndex: null == colorIndex
          ? _value.colorIndex
          : colorIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShareCardConfigImpl implements _ShareCardConfig {
  const _$ShareCardConfigImpl(
      {required this.topicId, required this.colorIndex});

  factory _$ShareCardConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShareCardConfigImplFromJson(json);

  @override
  final String topicId;
  @override
  final int colorIndex;

  @override
  String toString() {
    return 'ShareCardConfig(topicId: $topicId, colorIndex: $colorIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShareCardConfigImpl &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.colorIndex, colorIndex) ||
                other.colorIndex == colorIndex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, topicId, colorIndex);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShareCardConfigImplCopyWith<_$ShareCardConfigImpl> get copyWith =>
      __$$ShareCardConfigImplCopyWithImpl<_$ShareCardConfigImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShareCardConfigImplToJson(
      this,
    );
  }
}

abstract class _ShareCardConfig implements ShareCardConfig {
  const factory _ShareCardConfig(
      {required final String topicId,
      required final int colorIndex}) = _$ShareCardConfigImpl;

  factory _ShareCardConfig.fromJson(Map<String, dynamic> json) =
      _$ShareCardConfigImpl.fromJson;

  @override
  String get topicId;
  @override
  int get colorIndex;
  @override
  @JsonKey(ignore: true)
  _$$ShareCardConfigImplCopyWith<_$ShareCardConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
